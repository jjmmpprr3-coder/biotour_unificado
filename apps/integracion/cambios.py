"""El administrador de BioTour revisa en el panel las propuestas de cambio que los emprendedores
hacen desde su Espacio Emprendedor (tabla solicitud_cambio) y, al aprobarlas, se aplican.

Los datos bancarios nunca se muestran en el panel: se aplican tal como llegaron (cifrados).
"""
from django.core.exceptions import ValidationError
from django.db import transaction
from django.utils import timezone

from apps.catalogo.models import Foto
from apps.comun.cifrado import descifrar
from apps.comun.notificaciones import notificar
from apps.emprendedor.cambios import CAMPOS_BANCO, CAMPOS_INFO
from apps.emprendedor.models import SolicitudCambio
from apps.usuarios.models import PerfilEmprendedor

T = SolicitudCambio.Tipo
CAMPOS_NUMERICOS = {'latitud', 'longitud'}


ETIQUETAS = {
    'banco': 'Banco', 'tipo_cuenta': 'Tipo de cuenta', 'numero_cuenta': 'Número de cuenta', 'titular': 'Titular',
    'rut_titular': 'RUT del titular', 'nombre': 'Nombre', 'descripcion': 'Descripción', 'sector': 'Sector',
    'direccion_exacta': 'Dirección', 'indicaciones_acceso': 'Cómo llegar', 'latitud': 'Latitud',
    'longitud': 'Longitud', 'hora_ingreso': 'Hora de ingreso', 'hora_salida': 'Hora de salida',
    'incluye': 'Incluye', 'no_incluye': 'No incluye', 'restricciones': 'Restricciones',
    'requisitos_participacion': 'Requisitos para participar', 'condiciones_seguridad': 'Condiciones de seguridad',
    'normas': 'Normas del lugar', 'politica_cancelacion': 'Política de cancelación', 'accesible': 'Accesible',
    'accesibilidad_detalle': 'Detalle de accesibilidad', 'actividades': 'Actividades', 'comuna': 'Comuna',
    'categoria': 'Categoría', 'tipo': 'Tipo', 'telefono_contacto': 'Teléfono de contacto',
    'correo_contacto': 'Correo de contacto', 'texto_alternativo': 'Descripción de la foto',
}


def etiqueta(campo):
    return ETIQUETAS.get(campo, campo.replace('_', ' ').capitalize())


def resumen(solicitud):
    """Lo que ve el administrador: valor actual → valor propuesto (sin datos bancarios)."""
    if solicitud.tipo == T.DATOS_BANCARIOS:
        return [(etiqueta(campo), '—', '•••• (dato protegido)') for campo in (solicitud.datos_nuevos or {})]
    actuales = solicitud.datos_actuales or {}
    return [(etiqueta(campo), actuales.get(campo, '—'), valor) for campo, valor in (solicitud.datos_nuevos or {}).items()]


def _aplicar(s):
    datos = s.datos_nuevos or {}
    emp = s.emprendimiento
    if s.tipo == T.INFORMACION_PUBLICA:
        for campo, valor in datos.items():
            if campo not in CAMPOS_INFO:
                continue
            if campo == 'actividades':
                emp.actividades.set(valor or [])
            else:
                setattr(emp, campo, (valor if valor not in ('', None) else None) if campo in CAMPOS_NUMERICOS else valor)
        emp.full_clean(exclude=['actividades', 'ficha_portal'])
        emp.save()
    elif s.tipo == T.DATOS_BANCARIOS:
        perfil = PerfilEmprendedor.objects.get(usuario=s.emprendedor)
        for campo, valor in datos.items():
            if campo in CAMPOS_BANCO:
                setattr(perfil, campo, descifrar(valor))  # el campo lo vuelve a cifrar al guardar
        perfil.save()
    elif s.tipo == T.FOTOGRAFIA:
        portada = not emp.fotos.filter(es_portada=True).exists()
        Foto.objects.create(emprendimiento=emp, modalidad=s.modalidad, imagen=datos['archivo'],
                            texto_alternativo=(datos.get('texto_alternativo') or emp.nombre)[:200],
                            es_portada=portada, orden=emp.fotos.count())
    elif s.tipo == T.ELIMINAR_FOTOGRAFIA:
        emp.fotos.filter(pk=datos.get('foto_id')).delete()
    elif s.tipo == T.CAMBIO_PLAN:
        # BioTour no cobra en línea: el plan se cambia al registrar el pago (Membresías e ingresos).
        pass


@transaction.atomic
def resolver(solicitud, admin, aprobar, comentario=''):
    if solicitud.estado != SolicitudCambio.Estado.PENDIENTE:
        raise ValidationError('Esta propuesta ya fue revisada.')
    comentario = (comentario or '').strip()
    if not aprobar and len(comentario) < 5:
        raise ValidationError('Indica el motivo del rechazo.')
    if aprobar:
        _aplicar(solicitud)
    solicitud.estado = SolicitudCambio.Estado.APROBADA if aprobar else SolicitudCambio.Estado.RECHAZADA
    solicitud.comentario_admin = comentario[:1000]
    solicitud.revisado_por = admin
    solicitud.revisado_en = timezone.now()
    solicitud.save(update_fields=['estado', 'comentario_admin', 'revisado_por', 'revisado_en'])
    texto = 'aprobada' if aprobar else 'rechazada'
    notificar('cambio_aprobado' if aprobar else 'cambio_rechazado', f'Propuesta {texto}',
              f'Tu propuesta de {solicitud.get_tipo_display().lower()} fue {texto}.'
              + (f' Comentario de BioTour: {comentario}' if comentario else ''),
              destinatario_id=solicitud.emprendedor_id, enlace='/emprendedor/cambios',
              datos={'solicitud_id': solicitud.pk})
    return solicitud
