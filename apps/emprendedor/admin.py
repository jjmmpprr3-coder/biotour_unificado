from django.contrib import admin

from .models import SolicitudCambio


@admin.register(SolicitudCambio)
class SolicitudCambioAdmin(admin.ModelAdmin):
    list_display = ["creado_en", "tipo", "emprendedor", "emprendimiento", "estado"]
    list_filter = ["estado", "tipo"]
