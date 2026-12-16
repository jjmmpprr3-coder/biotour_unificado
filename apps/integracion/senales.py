"""Reseñas: una sola moderación para todo BioTour.

1. El viajero evalúa su estadía en Reservas (apps.calificaciones.Evaluacion).
2. Se crea la reseña PENDIENTE en el portal (apps.calidad.Resena) de la ficha vinculada.
3. El administrador la publica o rechaza en el panel (Calidad → Reseñas por revisar).
4. La decisión vuelve a la evaluación de Reservas y se recalculan los promedios de ambos lados.
"""
import logging

from django.core.exceptions import ValidationError
from django.db import transaction
from django.db.models.signals import post_save
from django.dispatch import receiver

from apps.calidad.models import EstadoResena, Resena
from apps.calificaciones.models import Evaluacion
from apps.calificaciones.services import recalcular_emprendimiento
from apps.catalogo.models import Emprendimiento as Oferta

log = logging.getLogger(__name__)
PREFIJO = 'RES-'  # id_reserva_externa = RES-<id de la reserva en el módulo de Reservas>


def clave_reserva(evaluacion):
    return f'{PREFIJO}{evaluacion.reserva_id}'


@receiver(post_save, sender=Evaluacion, dispatch_uid='integracion_evaluacion_a_resena')
def evaluacion_a_resena(sender, instance, created, raw=False, **kwargs):
    if raw or not created:
        return
    id_ficha = Oferta.objects.filter(pk=instance.emprendimiento_id).values_list('ficha_portal_id', flat=True).first()
    if id_ficha is None:
        return  # el emprendimiento de Reservas aún no está vinculado a una ficha del portal
    from apps.calidad.resenas import recibir_resena
    nombre = (instance.viajero.nombre or 'Viajero').split(' ')[0]
    try:
        recibir_resena(id_ficha, clave_reserva(instance), nombre, instance.calificacion_general,
                       instance.comentario)
    except ValidationError as error:
        log.warning('No se pudo enviar la evaluación %s al portal: %s', instance.pk, error)


@receiver(post_save, sender=Resena, dispatch_uid='integracion_resena_a_evaluacion')
def resena_a_evaluacion(sender, instance, created, raw=False, **kwargs):
    if raw or created or instance.estado == EstadoResena.PENDIENTE:
        return
    if not instance.id_reserva_externa.startswith(PREFIJO):
        return
    id_reserva = instance.id_reserva_externa[len(PREFIJO):]
    evaluacion = Evaluacion.objects.filter(reserva_id=id_reserva).select_related('emprendimiento').first()
    if evaluacion is None or evaluacion.estado_moderacion != Evaluacion.Moderacion.PENDIENTE:
        return
    publicada = instance.estado == EstadoResena.PUBLICADA
    evaluacion.estado_moderacion = (Evaluacion.Moderacion.PUBLICADA if publicada
                                    else Evaluacion.Moderacion.RECHAZADA)
    evaluacion.motivo_moderacion = '' if publicada else (instance.motivo_rechazo or '')
    evaluacion.moderada_por = instance.admin_moderador
    evaluacion.moderada_en = instance.fecha_moderacion
    evaluacion.save(update_fields=['estado_moderacion', 'motivo_moderacion', 'moderada_por', 'moderada_en'])
    recalcular_emprendimiento(evaluacion.emprendimiento)


@receiver(post_save, sender=Oferta, dispatch_uid='integracion_oferta_a_ficha')
def oferta_a_ficha(sender, instance, created, raw=False, update_fields=None, **kwargs):
    """Cada emprendimiento nuevo de Reservas tiene su ficha en el portal; los cambios se reflejan allá."""
    if raw:
        return
    from .vinculo import sincronizar, vincular
    if created or not instance.ficha_portal_id:
        pk = instance.pk

        def _vincular():
            oferta = Oferta.objects.filter(pk=pk, ficha_portal__isnull=True).select_related('emprendedor').first()
            if oferta:
                try:
                    vincular(oferta)
                except Exception:  # nunca debe romper el flujo de Reservas
                    log.exception('No se pudo crear la ficha del portal para la oferta %s', pk)
        transaction.on_commit(_vincular)
    elif update_fields is None or {'nombre', 'descripcion', 'estado'} & set(update_fields):
        sincronizar(instance)


@receiver(post_save, sender='emprendimientos.EmprendimientoFormal', dispatch_uid='integracion_formal_a_oferta')
def formal_a_oferta(sender, instance, created, raw=False, **kwargs):
    """Cuando BioTour aprueba un emprendimiento FORMAL en el panel, se prepara su oferta en Reservas."""
    if raw or not created:
        return
    pk = instance.pk

    def _crear():
        from apps.emprendimientos.models import Emprendimiento
        from .vinculo import oferta_desde_ficha
        ficha = Emprendimiento.objects.filter(pk=pk).select_related('solicitud', 'comuna', 'categoria').first()
        if ficha:
            try:
                oferta_desde_ficha(ficha)
            except Exception:
                log.exception('No se pudo crear la oferta de Reservas de la ficha %s', pk)
    transaction.on_commit(_crear)
