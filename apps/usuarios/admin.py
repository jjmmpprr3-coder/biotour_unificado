from django.contrib import admin

from .models import PerfilEmprendedor

# El usuario se administra desde apps.cuentas (un solo usuario para todo BioTour).


@admin.register(PerfilEmprendedor)
class PerfilEmprendedorAdmin(admin.ModelAdmin):
    list_display = ("razon_social", "usuario", "telefono_contacto",
                    "compromiso_calidad_aceptado_en")
    search_fields = ("razon_social", "usuario__email")
