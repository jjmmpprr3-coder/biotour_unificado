"""Promedio, rangos y permanencia (sección 7.15 J y K; decisión D-17)."""
from decimal import ROUND_HALF_UP, Decimal

from django.db.models import Avg, Count

RANGOS = [  # (mínimo visible, etiqueta)
    (Decimal("4.5"), "Excelente"),
    (Decimal("4.0"), "Muy bueno"),
    (Decimal("3.0"), "Bueno"),
    (Decimal("2.0"), "Regular"),
    (Decimal("1.0"), "Deficiente"),
]
SIN_EVALUACIONES = "Nuevo en BioTour"
MINIMO_EVALUACIONES_SUSPENSION = 5


def promedio_visible(promedio_real):
    """Redondeo a 1 decimal, mitad hacia arriba (4,45 → 4,5)."""
    if promedio_real is None:
        return None
    return Decimal(str(promedio_real)).quantize(Decimal("0.1"), rounding=ROUND_HALF_UP)


def rango(promedio_real):
    """El rango usa el valor VISIBLE."""
    visible = promedio_visible(promedio_real)
    if visible is None:
        return SIN_EVALUACIONES
    for minimo, etiqueta in RANGOS:
        if visible >= minimo:
            return etiqueta
    return "Deficiente"


def estado_permanencia(promedio_real, cantidad):
    """La permanencia usa el promedio REAL, sin redondear (T&C prestadores 16.1)."""
    if not cantidad:
        return "NUEVO"
    real = Decimal(str(promedio_real))
    if real >= Decimal("4.5"):
        return "ACTIVO_DESTACADO"
    if real >= Decimal("4.0"):
        return "ACTIVO"
    if real >= Decimal("3.0"):
        return "EN_OBSERVACION"
    if cantidad >= MINIMO_EVALUACIONES_SUSPENSION:
        return "SUSPENDIDO"  # el admin debe CONFIRMAR la suspensión (D-11)
    return "EN_OBSERVACION"


def recalcular_emprendimiento(emprendimiento):
    """Recalcula los valores cacheados con las evaluaciones PUBLICADAS."""
    datos = emprendimiento.evaluaciones.filter(estado_moderacion="PUBLICADA").aggregate(
        promedio=Avg("calificacion_general"), cantidad=Count("id"))
    promedio = datos["promedio"]
    emprendimiento.calificacion_promedio = (
        Decimal(str(promedio)).quantize(Decimal("0.01"), rounding=ROUND_HALF_UP)
        if promedio is not None else None)
    emprendimiento.cantidad_evaluaciones = datos["cantidad"]
    emprendimiento.estado_permanencia = estado_permanencia(promedio, datos["cantidad"])
    emprendimiento.save(update_fields=["calificacion_promedio", "cantidad_evaluaciones",
                                       "estado_permanencia", "actualizado_en"])
    return emprendimiento
