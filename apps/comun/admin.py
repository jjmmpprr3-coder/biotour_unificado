from django.contrib import admin

from .models import Notificacion, RegistroActividad


@admin.register(Notificacion)
class NotificacionAdmin(admin.ModelAdmin):
    list_display = ["creado_en", "tipo", "titulo", "destinatario", "destinatario_rol", "leida"]
    list_filter = ["tipo", "leida", "destinatario_rol"]


@admin.register(RegistroActividad)
class RegistroActividadAdmin(admin.ModelAdmin):
    list_display = ["fecha", "accion", "usuario", "rol", "entidad", "entidad_id"]
    list_filter = ["accion", "rol"]
    readonly_fields = [f.name for f in RegistroActividad._meta.fields]  # bitácora: solo lectura
