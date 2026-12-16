"""Precio de referencia y filtro por presupuesto (RF-01 y RF-12).

El precio lo define el emprendedor en el módulo de Reservas (modalidades). La ficha del portal toma
el precio «desde» de su oferta vinculada. Un emprendimiento sin precio publicado (informal o con
la oferta en borrador) no se descarta por presupuesto: se muestra como «Precio por confirmar».
"""
from django.utils.translation import gettext_lazy as _

PRESUPUESTOS = [
    (30000, _('Hasta $30.000')),
    (50000, _('Hasta $50.000')),
    (80000, _('Hasta $80.000')),
    (120000, _('Hasta $120.000')),
]


def filtrar_presupuesto(consulta, maximo):
    """Quita los emprendimientos cuyo precio desde supera el presupuesto."""
    if not maximo:
        return consulta
    return consulta.exclude(oferta_reservas__estado='PUBLICADO', oferta_reservas__precio_desde__gt=maximo)


def precio_referencia(emprendimiento):
    """(monto, unidad) del precio desde publicado en Reservas, o (None, '') si no hay."""
    oferta = getattr(emprendimiento, 'oferta_reservas', None)
    if oferta is None or oferta.estado != 'PUBLICADO' or not oferta.precio_desde:
        return None, ''
    modalidad = oferta.modalidades.filter(activo=True, precio=oferta.precio_desde).first()
    return oferta.precio_desde, (modalidad.get_tipo_precio_display() if modalidad else '')


def con_precio_y_rango(emprendimientos):
    """Agrega precio, unidad y rango de calificación a cada emprendimiento (para las tarjetas)."""
    from apps.calificaciones.services import rango
    lista = list(emprendimientos)
    for e in lista:
        e.precio, e.unidad_precio = precio_referencia(e)
        e.rango = rango(e.calificacion_promedio) if e.calificacion_promedio is not None else ''
    return lista
