"""python manage.py preparar_reservas_demo — deja reservables las fichas FORMALES del portal en la demo.

Las fichas del portal cargadas antes de la unión tienen su oferta de Reservas en BORRADOR y sin modalidades.
Este comando crea UNA modalidad de ejemplo (marcada como tal) en cada oferta que no tenga ninguna y la publica,
para poder mostrar el flujo completo de reserva. En un sistema real esto lo hace cada emprendedor en su
Espacio Emprendedor. No modifica ofertas que ya tienen modalidades.
"""
from django.core.management.base import BaseCommand
from django.db import transaction

from apps.catalogo.models import Emprendimiento as Oferta
from apps.catalogo.models import Modalidad

# Datos de ejemplo (demostración): el emprendedor los reemplaza en su Espacio Emprendedor.
DESCRIPCION = {
    'ALOJAMIENTO': 'Cabaña con cocina equipada, baño privado, calefacción a leña y terraza con vista a la montaña.',
    'EXPERIENCIA': 'Recorrido guiado por un guía local, con equipo de seguridad incluido.',
}
FOTO_EJEMPLO = 'img/portal/foto-4.jpg'


def modalidad_ejemplo(oferta):
    if oferta.tipo == 'ALOJAMIENTO':
        return dict(nombre='Cabaña para 4 personas', precio=45000, tipo_precio='POR_NOCHE', capacidad_maxima=4)
    return dict(nombre='Experiencia guiada', precio=20000, tipo_precio='POR_PERSONA', capacidad_maxima=8,
                duracion_minutos=180)


def agregar_foto(oferta):
    """Si la oferta no tiene fotos, usa como portada la foto de su ficha del portal o una foto del Biobío del proyecto."""
    from django.contrib.staticfiles import finders
    from django.core.files import File
    from apps.catalogo.models import Foto
    if oferta.fotos.exists():
        return
    ficha = oferta.ficha_portal
    medio = ficha.portada if ficha else None
    foto = Foto(emprendimiento=oferta, texto_alternativo=f'Imagen referencial de {oferta.nombre}', es_portada=True)
    if medio is not None:
        foto.imagen.name = medio.archivo.name
        foto.save()
        return
    # Misma imagen referencial que muestra la ficha del portal (static/img/portal/foto-N.jpg).
    ruta = finders.find(f'img/portal/foto-{ficha.pk % 10}.jpg' if ficha else FOTO_EJEMPLO)
    if ruta:
        with open(ruta, 'rb') as f:
            foto.imagen.save('portada.jpg', File(f), save=True)


class Command(BaseCommand):
    help = 'Crea una modalidad de ejemplo y publica las ofertas en borrador de las fichas formales del portal.'

    @transaction.atomic
    def handle(self, *args, **opciones):
        total = 0
        for oferta in Oferta.objects.filter(ficha_portal__isnull=False).exclude(estado='BORRADOR'):
            Modalidad.objects.filter(emprendimiento=oferta, descripcion__startswith='Dato de ejemplo').update(
                descripcion=DESCRIPCION[oferta.tipo])  # versión anterior de este comando
            if oferta.modalidades.exists() and not oferta.fotos.exists():
                agregar_foto(oferta)
        for oferta in Oferta.objects.filter(estado='BORRADOR', ficha_portal__isnull=False):
            if oferta.modalidades.exists():
                continue
            Modalidad.objects.create(emprendimiento=oferta, descripcion=DESCRIPCION[oferta.tipo], **modalidad_ejemplo(oferta))
            agregar_foto(oferta)
            oferta.recalcular_precio_desde()
            oferta.estado = 'PUBLICADO'
            oferta.save(update_fields=['estado', 'actualizado_en'])
            total += 1
            self.stdout.write(f'  {oferta.nombre}: modalidad de ejemplo creada y oferta publicada')
        self.stdout.write(self.style.SUCCESS(f'Listo: {total} oferta(s) preparadas para reservar.'))
        limpiar_datos_de_prueba(self.stdout)


TEXTO_ANTIGUO = 'Ficha creada desde el módulo de Reservas (proyecto unificado).'
TEXTO_NUEVO = 'Ficha creada por el emprendedor desde su Espacio Emprendedor.'


def limpiar_datos_de_prueba(salida):
    """Quita restos de las pruebas de desarrollo que no debe ver un viajero ni la administradora."""
    from apps.afiliacion.models import SolicitudAfiliacion
    from apps.calidad.models import Resena
    from apps.calidad.resenas import recalcular_calificacion
    SolicitudAfiliacion.objects.filter(descripcion_propuesta=TEXTO_ANTIGUO).update(descripcion_propuesta=TEXTO_NUEVO)
    pruebas = Resena.objects.filter(comentario__icontains='<script').select_related('emprendimiento')
    fichas = {r.emprendimiento for r in pruebas}
    borradas = pruebas.count()
    pruebas.delete()
    for ficha in fichas:
        recalcular_calificacion(ficha)
    if borradas:
        salida.write(f'  {borradas} reseña(s) de prueba eliminadas.')
