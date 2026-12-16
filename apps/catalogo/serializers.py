"""Serializadores PÚBLICOS del catálogo. Nunca incluyen dirección exacta, coordenadas,
indicaciones de acceso, contacto ni datos bancarios (sección 12.3, CP-21)."""
from django.db.models import Avg
from rest_framework import serializers

from apps.calificaciones.services import promedio_visible, rango
from apps.reservas.services import POLITICAS_DESCRIPCION

from .models import Emprendimiento, Foto, Modalidad, ServicioAdicional


def calificacion_publica(emp):
    # Si el emprendimiento tiene ficha publicada en BioTour, se muestra la misma nota que ve el viajero
    # en la ficha (todas las reseñas publicadas); así el número es igual en todas las pantallas.
    ficha = emp.ficha_portal if emp.ficha_portal_id else None
    if ficha is not None and ficha.total_resenas:
        return {"promedio": float(ficha.calificacion_promedio), "cantidad": ficha.total_resenas,
                "rango": rango(ficha.calificacion_promedio)}
    if not emp.cantidad_evaluaciones:
        return {"promedio": None, "cantidad": 0, "rango": rango(None)}
    return {"promedio": float(promedio_visible(emp.calificacion_promedio)),
            "cantidad": emp.cantidad_evaluaciones, "rango": rango(emp.calificacion_promedio)}


class FotoSerializer(serializers.ModelSerializer):
    url = serializers.SerializerMethodField()

    class Meta:
        model = Foto
        fields = ["id", "url", "texto_alternativo", "es_portada", "modalidad"]

    def get_url(self, obj):
        return obj.imagen.url if obj.imagen else None


class EmprendimientoListaSerializer(serializers.ModelSerializer):
    comuna_nombre = serializers.CharField(source="get_comuna_display")
    categoria_nombre = serializers.CharField(source="get_categoria_display")
    portada = serializers.SerializerMethodField()
    calificacion = serializers.SerializerMethodField()
    tipo_precio_desde = serializers.SerializerMethodField()

    class Meta:
        model = Emprendimiento
        fields = ["id", "nombre", "tipo", "categoria", "categoria_nombre", "comuna",
                  "comuna_nombre", "sector", "precio_desde", "tipo_precio_desde", "portada",
                  "calificacion", "accesible", "politica_cancelacion"]

    def get_portada(self, obj):
        fotos = [f for f in obj.fotos.all() if f.modalidad_id is None]
        foto = next((f for f in fotos if f.es_portada), fotos[0] if fotos else None)
        return FotoSerializer(foto).data if foto else None

    def get_calificacion(self, obj):
        return calificacion_publica(obj)

    def get_tipo_precio_desde(self, obj):
        activas = sorted((m for m in obj.modalidades.all() if m.activo), key=lambda m: m.precio)
        return activas[0].get_tipo_precio_display() if activas else None


class ModalidadPublicaSerializer(serializers.ModelSerializer):
    tipo_precio_nombre = serializers.CharField(source="get_tipo_precio_display")
    fotos = FotoSerializer(many=True, read_only=True)

    class Meta:
        model = Modalidad
        fields = ["id", "nombre", "descripcion", "caracteristicas", "precio", "tipo_precio",
                  "tipo_precio_nombre", "capacidad_minima", "capacidad_maxima",
                  "duracion_minutos", "hora_inicio", "fotos"]


class AdicionalPublicoSerializer(serializers.ModelSerializer):
    tipo_cobro_nombre = serializers.CharField(source="get_tipo_cobro_display")
    modalidades = serializers.SerializerMethodField()

    class Meta:
        model = ServicioAdicional
        fields = ["id", "nombre", "descripcion", "precio", "tipo_cobro", "tipo_cobro_nombre",
                  "cantidad_maxima", "modalidades"]

    def get_modalidades(self, obj):
        return [m.id for m in obj.modalidades.all()]


class EmprendimientoDetalleSerializer(EmprendimientoListaSerializer):
    fotos = serializers.SerializerMethodField()
    actividades = serializers.SlugRelatedField(many=True, read_only=True, slug_field="nombre")
    modalidades = serializers.SerializerMethodField()
    adicionales = serializers.SerializerMethodField()
    politica = serializers.SerializerMethodField()

    class Meta(EmprendimientoListaSerializer.Meta):
        fields = EmprendimientoListaSerializer.Meta.fields + [
            "descripcion", "fotos", "actividades", "accesibilidad_detalle", "hora_ingreso",
            "hora_salida", "incluye", "no_incluye", "restricciones", "requisitos_participacion",
            "condiciones_seguridad", "normas", "modalidades", "adicionales", "politica"]

    def get_fotos(self, obj):
        return FotoSerializer([f for f in obj.fotos.all() if f.modalidad_id is None],
                              many=True).data

    def get_modalidades(self, obj):
        return ModalidadPublicaSerializer([m for m in obj.modalidades.all() if m.activo],
                                          many=True).data

    def get_adicionales(self, obj):
        return AdicionalPublicoSerializer([a for a in obj.adicionales.all() if a.activo],
                                          many=True).data

    def get_politica(self, obj):
        return {"codigo": obj.politica_cancelacion,
                **POLITICAS_DESCRIPCION[obj.politica_cancelacion]}

    def get_calificacion(self, obj):
        datos = calificacion_publica(obj)
        criterios = obj.evaluaciones.filter(estado_moderacion="PUBLICADA").aggregate(
            atencion=Avg("atencion"), limpieza=Avg("limpieza"), cumplimiento=Avg("cumplimiento"),
            calidad_seguridad=Avg("calidad_seguridad"), precio_calidad=Avg("precio_calidad"))
        datos["criterios"] = {k: (float(promedio_visible(v)) if v is not None else None)
                              for k, v in criterios.items()}
        return datos
