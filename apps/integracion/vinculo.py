"""Vínculo 1:1 entre la oferta de Reservas (res_emprendimiento) y la ficha pública del portal (emprendimiento)."""
from django.db import transaction
from django.utils import timezone

from apps.afiliacion.models import EstadoSolicitud, Modalidad, Plan, SituacionTributaria, SolicitudAfiliacion, TipoPersona
from apps.catalogos.models import Categoria, Comuna
from apps.emprendimientos.models import (Emprendimiento, EmprendimientoFormal, EstadoEmprendimiento,
                                         MediaEmprendimiento, TipoMedio)

# Categorías de Reservas → categorías del portal.
CATEGORIAS = {
    'CABANAS': 'Hospedaje', 'CAMPING': 'Hospedaje', 'HOSPEDAJE': 'Hospedaje',
    'CANOPY': 'Servicios turísticos', 'CABALGATA': 'Servicios turísticos',
    'TOUR': 'Servicios turísticos', 'OTRA_EXPERIENCIA': 'Servicios turísticos',
}


# Intereses del portal según la categoría de Reservas (para «Quiero descubrir» y los filtros de Explorar).
INTERESES = {
    'CABANAS': ['Naturaleza', 'Vida de campo'], 'CAMPING': ['Naturaleza', 'Vida de campo', 'Aventura'],
    'HOSPEDAJE': ['Vida de campo', 'Cultura local'], 'CANOPY': ['Aventura', 'Naturaleza'],
    'CABALGATA': ['Aventura', 'Vida de campo'], 'TOUR': ['Cultura local', 'Naturaleza', 'Fotografía'],
    'OTRA_EXPERIENCIA': ['Naturaleza'],
}


def asignar_intereses(ficha, oferta):
    """Si la ficha aún no tiene intereses, le asigna los que corresponden a su categoría de Reservas."""
    from apps.catalogos.models import Interes
    if ficha.intereses.exists():
        return 0
    intereses = list(Interes.objects.filter(nombre__in=INTERESES.get(oferta.categoria, ['Naturaleza'])))
    ficha.intereses.add(*intereses)
    return len(intereses)


def crear_membresia(ficha, oferta):
    """La ficha del portal necesita su membresía (panel → Emprendimientos → Gestionar).

    Se copia la suscripción que el emprendedor tiene en Reservas (mismo plan por nombre, estado y fechas);
    si no tiene, parte en prueba gratis como cualquier afiliación aprobada.
    """
    from apps.membresias.models import EstadoSuscripcion, Suscripcion as Membresia
    from apps.membresias.servicios import iniciar_prueba_gratis
    from apps.suscripciones.models import Suscripcion as SuscripcionReservas
    if Membresia.objects.filter(emprendimiento=ficha).exists():
        return None
    origen = (SuscripcionReservas.objects.filter(emprendedor=oferta.emprendedor).select_related('plan')
              .order_by('-creado_en').first())
    plan = Plan.objects.filter(nombre__iexact=origen.plan.nombre).first() if origen else None
    plan = plan or Plan.objects.order_by('codigo').first()
    if origen is None:
        return iniciar_prueba_gratis(ficha, plan)
    estados = {'ACTIVA': EstadoSuscripcion.ACTIVA, 'EN_GRACIA': EstadoSuscripcion.ACTIVA,
               'SUSPENDIDA_PAGO': EstadoSuscripcion.VENCIDA, 'SUSPENDIDA_CALIFICACION': EstadoSuscripcion.OCULTA,
               'CANCELADA': EstadoSuscripcion.CANCELADA}
    return Membresia.objects.create(
        emprendimiento=ficha, plan=plan,
        precio_acordado=origen.precio_acordado if plan.precio_mensual != origen.precio_acordado else None,
        estado=estados.get(origen.estado, EstadoSuscripcion.ACTIVA),
        fecha_inicio_prueba=origen.fecha_activacion, fecha_fin_prueba=origen.fecha_activacion,
        fecha_activacion=origen.fecha_activacion, proximo_vencimiento=origen.proximo_vencimiento)


def _comuna(oferta):
    nombre = oferta.get_comuna_display()
    comuna, _ = Comuna.objects.get_or_create(nombre=nombre, defaults={'etapa': 2})
    return comuna


def _categoria(oferta):
    categoria, _ = Categoria.objects.get_or_create(nombre=CATEGORIAS.get(oferta.categoria, 'Servicios turísticos'))
    return categoria


@transaction.atomic
def vincular(oferta, admin=None):
    """Crea (si falta) la ficha del portal de una oferta de Reservas y deja el vínculo. Devuelve la ficha."""
    if oferta.ficha_portal_id:
        return oferta.ficha_portal
    perfil = getattr(oferta.emprendedor, 'perfil_emprendedor', None)
    rut = (perfil.rut if perfil and perfil.rut else '')[:12]
    if not rut or EmprendimientoFormal.objects.filter(rut=rut).exists():
        rut = f'SIN-RUT-{oferta.pk}'[:12]  # marca visible: el RUT aún no está informado en el portal
    ahora = timezone.now()
    comuna, categoria = _comuna(oferta), _categoria(oferta)
    solicitud = SolicitudAfiliacion.objects.create(
        comuna=comuna, categoria=categoria, plan=Plan.objects.order_by('codigo').first(), admin_revisor=admin,
        situacion_tributaria=SituacionTributaria.CON_INICIO, tipo_persona=TipoPersona.EMPRESA,
        rut_solicitante=rut, nombre_responsable=oferta.emprendedor.nombre[:100],
        nombre_emprendimiento=oferta.nombre[:120],
        telefono_privado=(perfil.telefono_contacto if perfil else '')[:20] or '+56900000000',
        email_contacto=(perfil.correo_contacto if perfil else oferta.emprendedor.email),
        direccion_exacta=(oferta.direccion_exacta or oferta.sector or comuna.nombre)[:200],
        registro_sernatur=(perfil.registro_sernatur if perfil else '') or None,
        descripcion_propuesta='Ficha creada por el emprendedor desde su Espacio Emprendedor.',
        acepta_terminos=True, acepta_compromiso_calidad=True, estado=EstadoSolicitud.APROBADA,
        modalidad_aprobada=Modalidad.FORMAL, fecha_resolucion=ahora)
    publicado = oferta.estado == 'PUBLICADO'
    ficha = Emprendimiento.objects.create(
        solicitud=solicitud, emprendedor=oferta.emprendedor, comuna=comuna, categoria=categoria,
        nombre=oferta.nombre[:120], descripcion=oferta.descripcion, sector=(oferta.sector or None) and oferta.sector[:80],
        tipo_formalizacion=Modalidad.FORMAL,
        estado=EstadoEmprendimiento.PUBLICADO if publicado else EstadoEmprendimiento.OCULTO,
        fecha_publicacion=ahora if publicado else None)
    EmprendimientoFormal.objects.create(emprendimiento=ficha, tipo_persona=TipoPersona.EMPRESA, rut=rut,
                                        razon_social=(perfil.razon_social if perfil else None),
                                        registro_sernatur=solicitud.registro_sernatur)
    for orden, foto in enumerate(oferta.fotos.filter(modalidad__isnull=True).order_by('-es_portada', 'orden')[:6]):
        if not MediaEmprendimiento.objects.filter(archivo=foto.imagen.name).exists():
            MediaEmprendimiento.objects.create(emprendimiento=ficha, tipo=TipoMedio.FOTO, archivo=foto.imagen.name,
                                               orden=orden, es_portada=(orden == 0), subido_por='BIOTOUR')
    oferta.ficha_portal = ficha
    oferta.save(update_fields=['ficha_portal', 'actualizado_en'])
    asignar_intereses(ficha, oferta)
    crear_membresia(ficha, oferta)
    traer_evaluaciones(oferta, ficha)
    return ficha


def traer_evaluaciones(oferta, ficha):
    """Copia al portal las evaluaciones que la oferta ya tenía, con el mismo estado de moderación."""
    from apps.calidad.models import Resena
    from apps.calidad.resenas import recalcular_calificacion
    from .senales import clave_reserva
    for ev in oferta.evaluaciones.select_related('viajero'):
        resena, creada = Resena.objects.get_or_create(
            id_reserva_externa=clave_reserva(ev),
            defaults={'emprendimiento': ficha, 'nombre_viajero': (ev.viajero.nombre or 'Viajero').split(' ')[0][:60],
                      'calificacion': ev.calificacion_general, 'comentario': (ev.comentario or '')[:1000]})
        if creada and ev.estado_moderacion != 'PENDIENTE':
            Resena.objects.filter(pk=resena.pk).update(  # update(): no dispara la señal de vuelta
                estado=ev.estado_moderacion, admin_moderador=ev.moderada_por, fecha_moderacion=ev.moderada_en,
                motivo_rechazo=(ev.motivo_moderacion or None) and ev.motivo_moderacion[:200])
    recalcular_calificacion(ficha)


def sincronizar(oferta):
    """Mantiene el nombre, la descripción y la visibilidad de la ficha igual que en Reservas."""
    ficha = oferta.ficha_portal
    if ficha is None or ficha.estado == EstadoEmprendimiento.DADO_DE_BAJA:
        return
    publicado = oferta.estado == 'PUBLICADO'
    ficha.nombre, ficha.descripcion = oferta.nombre[:120], oferta.descripcion
    # En BORRADOR la oferta aún se está armando: la ficha del portal queda como está.
    if oferta.estado != 'BORRADOR':
        ficha.estado = EstadoEmprendimiento.PUBLICADO if publicado else EstadoEmprendimiento.OCULTO
    if publicado and not ficha.fecha_publicacion:
        ficha.fecha_publicacion = timezone.now()
    ficha.save(update_fields=['nombre', 'descripcion', 'estado', 'fecha_publicacion'])


def oferta_desde_ficha(ficha):
    """Emprendimiento FORMAL aprobado en el portal → crea su oferta de Reservas en BORRADOR.

    El emprendedor completa modalidades y precios en su Espacio Emprendedor (/app/emprendedor) y la publica.
    Devuelve la oferta, o None si la ficha no es formal o ya tiene oferta.
    """
    from apps.catalogo.models import Emprendimiento as Oferta
    from apps.comun.constantes import Comuna as ComunaReservas
    from apps.usuarios.models import PerfilEmprendedor

    if not ficha.es_formal or Oferta.objects.filter(ficha_portal=ficha).exists():
        return None
    comunas = {etiqueta.lower(): valor for valor, etiqueta in ComunaReservas.choices}
    comuna = comunas.get(ficha.comuna.nombre.lower())
    if comuna is None:
        return None  # comuna fuera de la Región del Biobío: no se puede ofrecer en Reservas
    hospedaje = ficha.categoria.nombre.lower() == 'hospedaje'
    solicitud = ficha.solicitud
    PerfilEmprendedor.objects.get_or_create(usuario=ficha.emprendedor, defaults={
        'razon_social': (getattr(getattr(ficha, 'formal', None), 'razon_social', None) or solicitud.nombre_responsable)[:200],
        'rut': solicitud.rut_solicitante[:12], 'registro_sernatur': solicitud.registro_sernatur or '',
        'telefono_contacto': solicitud.telefono_privado, 'correo_contacto': solicitud.email_contacto})
    politica = getattr(getattr(ficha, 'formal', None), 'politica', None)
    oferta = Oferta(
        emprendedor=ficha.emprendedor, nombre=ficha.nombre, descripcion=ficha.descripcion or ficha.nombre,
        tipo='ALOJAMIENTO' if hospedaje else 'EXPERIENCIA', categoria='HOSPEDAJE' if hospedaje else 'OTRA_EXPERIENCIA',
        comuna=comuna, sector=ficha.sector or '', direccion_exacta=solicitud.direccion_exacta[:255],
        estado='BORRADOR', ficha_portal=ficha)
    if politica and politica.nombre.upper() in ('FLEXIBLE', 'MODERADA', 'ESTRICTA'):
        oferta.politica_cancelacion = politica.nombre.upper()
    oferta.save()
    return oferta
