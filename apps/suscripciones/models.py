"""Planes y suscripciones (secciones 7.12 y 7.13). Registro administrativo, sin pagos en línea."""
from django.conf import settings
from django.db import models


class Plan(models.Model):
    nombre = models.CharField(max_length=80, unique=True)
    descripcion = models.TextField(blank=True)
    beneficios = models.TextField(blank=True)
    precio_mensual = models.PositiveIntegerField(null=True, blank=True)  # nulo = "a convenir"
    activo = models.BooleanField(default=True)
    orden = models.PositiveSmallIntegerField(default=0)

    class Meta:
        db_table = "res_plan"
        ordering = ["orden"]
        verbose_name_plural = "planes"

    def __str__(self):
        return self.nombre


class Suscripcion(models.Model):
    class Estado(models.TextChoices):
        ACTIVA = "ACTIVA", "Activa"
        EN_GRACIA = "EN_GRACIA", "En período de gracia"
        SUSPENDIDA_PAGO = "SUSPENDIDA_PAGO", "Suspendida por falta de pago"
        SUSPENDIDA_CALIFICACION = "SUSPENDIDA_CALIFICACION", "Suspendida por calificación"
        CANCELADA = "CANCELADA", "Cancelada"

    emprendedor = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.PROTECT,
                                    related_name="suscripciones",
                                    limit_choices_to={"rol": "EMPRENDEDOR"})
    plan = models.ForeignKey(Plan, on_delete=models.PROTECT, related_name="suscripciones")
    precio_acordado = models.PositiveIntegerField()
    fecha_activacion = models.DateField()
    dia_renovacion = models.PositiveSmallIntegerField()
    proximo_vencimiento = models.DateField(db_index=True)
    estado = models.CharField(max_length=24, choices=Estado.choices, default=Estado.ACTIVA,
                              db_index=True)
    renovacion_automatica = models.BooleanField(default=True)
    cancelacion_solicitada_en = models.DateTimeField(null=True, blank=True)
    creado_en = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "res_suscripcion"
        ordering = ["-creado_en"]
        verbose_name = "suscripción"
        verbose_name_plural = "suscripciones"
        constraints = [
            models.CheckConstraint(condition=models.Q(dia_renovacion__gte=1,
                                                      dia_renovacion__lte=31),
                                   name="susc_dia_renovacion_valido"),
        ]

    def __str__(self):
        return f"{self.emprendedor} · {self.plan}"


class PagoSuscripcion(models.Model):
    suscripcion = models.ForeignKey(Suscripcion, on_delete=models.CASCADE, related_name="pagos")
    periodo_desde = models.DateField()
    periodo_hasta = models.DateField()
    monto = models.PositiveIntegerField()
    fecha_pago = models.DateField()
    medio = models.CharField(max_length=30, default="transferencia")
    observacion = models.TextField(blank=True)
    registrado_por = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL,
                                       null=True, related_name="+")
    creado_en = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "pago_suscripcion"
        ordering = ["-fecha_pago"]

    def __str__(self):
        return f"{self.suscripcion} {self.periodo_desde}–{self.periodo_hasta}"
