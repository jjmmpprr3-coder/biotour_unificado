from django.contrib import admin

from .models import PagoSuscripcion, Plan, Suscripcion

admin.site.register(Plan)
admin.site.register(PagoSuscripcion)


@admin.register(Suscripcion)
class SuscripcionAdmin(admin.ModelAdmin):
    list_display = ("emprendedor", "plan", "estado", "proximo_vencimiento")
    list_filter = ("estado", "plan")
