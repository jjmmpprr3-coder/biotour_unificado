from django.contrib import admin

from .models import Evaluacion


@admin.register(Evaluacion)
class EvaluacionAdmin(admin.ModelAdmin):
    list_display = ("reserva", "emprendimiento", "calificacion_general", "estado_moderacion",
                    "creada_en")
    list_filter = ("estado_moderacion", "revision_solicitada")
