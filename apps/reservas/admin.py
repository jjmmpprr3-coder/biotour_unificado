from django.contrib import admin

from .models import Reserva, ReservaAdicional


class ReservaAdicionalInline(admin.TabularInline):
    model = ReservaAdicional
    extra = 0


@admin.register(Reserva)
class ReservaAdmin(admin.ModelAdmin):
    list_display = ("codigo", "viajero", "modalidad", "fecha_inicio", "fecha_fin",
                    "cantidad_personas", "total_estimado", "estado")
    list_filter = ("estado", "politica_cancelacion", "estado_reembolso")
    search_fields = ("codigo", "viajero__email")
    inlines = [ReservaAdicionalInline]
