"""Catálogo (secciones 7.3 a 7.8): la ficha comercial única de cada emprendimiento.

emprendimiento 1─N modalidad 1─N disponibilidad
emprendimiento 1─N servicio_adicional N─M modalidad (adicional_modalidad)
emprendimiento 1─N foto (opcionalmente ligada a una modalidad)
emprendimiento N─M actividad (emprendimiento_actividad)
"""
from datetime import time

from django.conf import settings
from django.core.validators import MinValueValidator
from django.db import models
from django.db.models import Min, Q

from apps.comun.constantes import Comuna, PoliticaCancelacion


class Actividad(models.Model):
    """Actividades para el filtro del catálogo (trekking, pesca, kayak...)."""

    nombre = models.CharField(max_length=80, unique=True)
    activo = models.BooleanField(default=True)

    class Meta:
        db_table = "actividad"
        ordering = ["nombre"]
        verbose_name_plural = "actividades"

    def __str__(self):
        return self.nombre


class Emprendimiento(models.Model):
    class Tipo(models.TextChoices):
        ALOJAMIENTO = "ALOJAMIENTO", "Alojamiento"
        EXPERIENCIA = "EXPERIENCIA", "Experiencia"

    class Categoria(models.TextChoices):
        CABANAS = "CABANAS", "Cabañas"
        CAMPING = "CAMPING", "Camping"
        HOSPEDAJE = "HOSPEDAJE", "Hospedaje"
        CANOPY = "CANOPY", "Canopy"
        CABALGATA = "CABALGATA", "Cabalgata"
        TOUR = "TOUR", "Tour"
        OTRA_EXPERIENCIA = "OTRA_EXPERIENCIA", "Otra experiencia"

    class Estado(models.TextChoices):
        BORRADOR = "BORRADOR", "Borrador"
        PUBLICADO = "PUBLICADO", "Publicado"
        SUSPENDIDO_CALIFICACION = "SUSPENDIDO_CALIFICACION", "Suspendido por calificación"
        SUSPENDIDO_PAGO = "SUSPENDIDO_PAGO", "Suspendido por falta de pago"
        DESACTIVADO = "DESACTIVADO", "Desactivado"

    class Permanencia(models.TextChoices):
        NUEVO = "NUEVO", "Nuevo en BioTour"
        ACTIVO_DESTACADO = "ACTIVO_DESTACADO", "Activo destacado"
        ACTIVO = "ACTIVO", "Activo"
        EN_OBSERVACION = "EN_OBSERVACION", "En observación"
        SUSPENDIDO = "SUSPENDIDO", "Suspendido"

    emprendedor = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.PROTECT, related_name="emprendimientos_reserva",
        limit_choices_to={"rol": "EMPRENDEDOR"},
    )
    nombre = models.CharField(max_length=150)
    descripcion = models.TextField()
    tipo = models.CharField(max_length=12, choices=Tipo.choices)
    categoria = models.CharField(max_length=20, choices=Categoria.choices, db_index=True)
    comuna = models.CharField(max_length=25, choices=Comuna.choices, db_index=True)
    sector = models.CharField(max_length=120, blank=True)

    # Datos PRIVADOS: solo para el viajero con reserva ACEPTADA (sección 12.3).
    direccion_exacta = models.CharField(max_length=255, blank=True)
    latitud = models.DecimalField(max_digits=9, decimal_places=6, null=True, blank=True)
    longitud = models.DecimalField(max_digits=9, decimal_places=6, null=True, blank=True)
    indicaciones_acceso = models.TextField(blank=True)

    hora_ingreso = models.TimeField(default=time(15, 0))
    hora_salida = models.TimeField(default=time(12, 0))
    incluye = models.TextField(blank=True)
    no_incluye = models.TextField(blank=True)
    restricciones = models.TextField(blank=True)
    requisitos_participacion = models.TextField(blank=True)
    condiciones_seguridad = models.TextField(blank=True)
    normas = models.TextField(blank=True)

    politica_cancelacion = models.CharField(
        max_length=10, choices=PoliticaCancelacion.choices, default=PoliticaCancelacion.MODERADA,
    )
    accesible = models.BooleanField(default=False)
    accesibilidad_detalle = models.TextField(blank=True)
    actividades = models.ManyToManyField(
        Actividad, blank=True, related_name="emprendimientos", db_table="emprendimiento_actividad",
    )

    estado = models.CharField(max_length=24, choices=Estado.choices, default=Estado.BORRADOR,
                              db_index=True)
    # Valores cacheados: se recalculan al publicar evaluaciones / editar modalidades.
    calificacion_promedio = models.DecimalField(max_digits=3, decimal_places=2, null=True,
                                                blank=True)
    cantidad_evaluaciones = models.PositiveIntegerField(default=0)
    estado_permanencia = models.CharField(max_length=18, choices=Permanencia.choices,
                                          default=Permanencia.NUEVO)
    en_seguimiento_hasta = models.DateField(null=True, blank=True)
    precio_desde = models.PositiveIntegerField(null=True, blank=True, db_index=True)

    google_place_id = models.CharField(max_length=255, blank=True)
    # Punto de encuentro con el portal público: ficha publicada en el portal (apps.emprendimientos).
    ficha_portal = models.OneToOneField(
        "emprendimientos.Emprendimiento", on_delete=models.SET_NULL, null=True, blank=True,
        related_name="oferta_reservas", db_column="id_emprendimiento_portal",
    )
    creado_en = models.DateTimeField(auto_now_add=True)
    actualizado_en = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = "res_emprendimiento"  # proyecto unificado: "emprendimiento" es la ficha del portal
        ordering = ["nombre"]
        indexes = [
            models.Index(fields=["estado", "comuna"], name="emp_estado_comuna_idx"),
            models.Index(fields=["estado", "categoria"], name="emp_estado_categoria_idx"),
            models.Index(fields=["estado", "calificacion_promedio"], name="emp_estado_calif_idx"),
        ]

    def __str__(self):
        return self.nombre

    def recalcular_precio_desde(self, guardar=True):
        """precio_desde = precio mínimo de las modalidades activas (sección 7.4)."""
        self.precio_desde = self.modalidades.filter(activo=True).aggregate(m=Min("precio"))["m"]
        if guardar:
            Emprendimiento.objects.filter(pk=self.pk).update(precio_desde=self.precio_desde)
        return self.precio_desde


class Modalidad(models.Model):
    """Alternativa reservable dentro del emprendimiento (cabaña 4p, circuito 300 m...).

    Cada modalidad es UNA unidad reservable por día (decisión D-02).
    """

    class TipoPrecio(models.TextChoices):
        POR_PERSONA_NOCHE = "POR_PERSONA_NOCHE", "por persona / noche"
        POR_NOCHE = "POR_NOCHE", "por noche"
        POR_PERSONA = "POR_PERSONA", "por persona"
        POR_GRUPO = "POR_GRUPO", "por grupo"

    emprendimiento = models.ForeignKey(Emprendimiento, on_delete=models.CASCADE,
                                       related_name="modalidades")
    nombre = models.CharField(max_length=120)
    descripcion = models.TextField(blank=True)
    caracteristicas = models.TextField(blank=True)
    precio = models.PositiveIntegerField(validators=[MinValueValidator(1)], db_index=True)
    tipo_precio = models.CharField(max_length=18, choices=TipoPrecio.choices)
    capacidad_minima = models.PositiveSmallIntegerField(default=1,
                                                        validators=[MinValueValidator(1)])
    capacidad_maxima = models.PositiveSmallIntegerField(validators=[MinValueValidator(1)])
    duracion_minutos = models.PositiveIntegerField(null=True, blank=True)
    hora_inicio = models.TimeField(null=True, blank=True)
    activo = models.BooleanField(default=True)
    orden = models.PositiveSmallIntegerField(default=0)
    creado_en = models.DateTimeField(auto_now_add=True)
    actualizado_en = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = "modalidad"
        ordering = ["emprendimiento", "orden", "precio"]
        verbose_name_plural = "modalidades"
        indexes = [models.Index(fields=["emprendimiento", "activo"], name="mod_emp_activo_idx")]
        constraints = [
            models.CheckConstraint(condition=Q(precio__gt=0), name="mod_precio_positivo"),
            models.CheckConstraint(condition=Q(capacidad_minima__lte=models.F("capacidad_maxima")),
                                   name="mod_capacidad_valida"),
        ]

    def __str__(self):
        return f"{self.emprendimiento} · {self.nombre}"

    def save(self, *args, **kwargs):
        super().save(*args, **kwargs)
        self.emprendimiento.recalcular_precio_desde()

    def delete(self, *args, **kwargs):
        emprendimiento = self.emprendimiento
        resultado = super().delete(*args, **kwargs)
        emprendimiento.recalcular_precio_desde()
        return resultado


class ServicioAdicional(models.Model):
    """Tinaja, desayuno, traslado, arriendo de equipo... (sección 7.5)."""

    class TipoCobro(models.TextChoices):
        POR_RESERVA = "POR_RESERVA", "por reserva"
        POR_PERSONA = "POR_PERSONA", "por persona"
        POR_NOCHE = "POR_NOCHE", "por noche"
        POR_PERSONA_NOCHE = "POR_PERSONA_NOCHE", "por persona / noche"
        POR_UNIDAD = "POR_UNIDAD", "por unidad"

    emprendimiento = models.ForeignKey(Emprendimiento, on_delete=models.CASCADE,
                                       related_name="adicionales")
    nombre = models.CharField(max_length=120)
    descripcion = models.TextField(blank=True)
    precio = models.PositiveIntegerField(validators=[MinValueValidator(1)])
    tipo_cobro = models.CharField(max_length=18, choices=TipoCobro.choices)
    cantidad_maxima = models.PositiveSmallIntegerField(null=True, blank=True)
    activo = models.BooleanField(default=True)
    modalidades = models.ManyToManyField(Modalidad, blank=True, related_name="adicionales",
                                         db_table="adicional_modalidad")
    creado_en = models.DateTimeField(auto_now_add=True)
    actualizado_en = models.DateTimeField(auto_now=True)

    class Meta:
        db_table = "servicio_adicional"
        ordering = ["emprendimiento", "nombre"]
        verbose_name = "servicio adicional"
        verbose_name_plural = "servicios adicionales"
        constraints = [
            models.CheckConstraint(condition=Q(precio__gt=0), name="adic_precio_positivo"),
        ]

    def __str__(self):
        return f"{self.nombre} ({self.emprendimiento})"


def ruta_foto(instancia, nombre):
    import uuid
    from pathlib import Path

    extension = Path(nombre).suffix.lower() or ".jpg"
    return f"servicios/{instancia.emprendimiento_id}/{uuid.uuid4().hex}{extension}"


class Foto(models.Model):
    """Fotos PUBLICADAS. Las propuestas esperan en media/pendientes (tabla solicitud_cambio)."""

    emprendimiento = models.ForeignKey(Emprendimiento, on_delete=models.CASCADE,
                                       related_name="fotos")
    modalidad = models.ForeignKey(Modalidad, on_delete=models.CASCADE, null=True, blank=True,
                                  related_name="fotos")
    imagen = models.ImageField(upload_to=ruta_foto, max_length=255)
    texto_alternativo = models.CharField(max_length=200)
    orden = models.PositiveSmallIntegerField(default=0)
    es_portada = models.BooleanField(default=False)
    creado_en = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "foto"
        ordering = ["emprendimiento", "-es_portada", "orden"]

    def __str__(self):
        return self.texto_alternativo


class Disponibilidad(models.Model):
    """Estado de un día de una modalidad. Un día SIN fila está LIBRE.

    UNIQUE(modalidad, fecha) es la última barrera contra reservas solapadas (RNF-04).
    """

    class Estado(models.TextChoices):
        LIBRE = "LIBRE", "Libre"
        BLOQUEADA = "BLOQUEADA", "Bloqueada"
        RESERVADA = "RESERVADA", "Reservada"

    class Origen(models.TextChoices):
        MANUAL = "MANUAL", "Manual"
        RESERVA = "RESERVA", "Reserva"
        GOOGLE = "GOOGLE", "Google Calendar"

    modalidad = models.ForeignKey(Modalidad, on_delete=models.CASCADE,
                                  related_name="disponibilidad")
    fecha = models.DateField()
    estado = models.CharField(max_length=10, choices=Estado.choices)
    reserva = models.ForeignKey("reservas.Reserva", on_delete=models.CASCADE, null=True,
                                blank=True, related_name="dias")
    origen = models.CharField(max_length=8, choices=Origen.choices, default=Origen.MANUAL)
    creado_en = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "disponibilidad"
        ordering = ["modalidad", "fecha"]
        verbose_name_plural = "disponibilidad"
        constraints = [
            models.UniqueConstraint(fields=["modalidad", "fecha"],
                                    name="disp_modalidad_fecha_uniq"),
        ]
        # Regla "RESERVADA siempre con reserva" se valida en reservas.services: un CHECK
        # en la base choca con el borrado en cascada de Django en MySQL/MariaDB.

    def __str__(self):
        return f"{self.modalidad} {self.fecha} {self.estado}"
