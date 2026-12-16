from django.contrib import admin

from .models import Actividad, Disponibilidad, Emprendimiento, Foto, Modalidad, ServicioAdicional


class ModalidadInline(admin.TabularInline):
    model = Modalidad
    extra = 0
    fields = ("nombre", "precio", "tipo_precio", "capacidad_minima", "capacidad_maxima", "activo")


@admin.register(Emprendimiento)
class EmprendimientoAdmin(admin.ModelAdmin):
    list_display = ("nombre", "emprendedor", "comuna", "categoria", "estado", "precio_desde",
                    "calificacion_promedio", "cantidad_evaluaciones", "estado_permanencia")
    list_filter = ("estado", "categoria", "comuna", "estado_permanencia")
    search_fields = ("nombre", "emprendedor__email")
    filter_horizontal = ("actividades",)
    readonly_fields = ("precio_desde", "calificacion_promedio", "cantidad_evaluaciones")
    inlines = [ModalidadInline]


@admin.register(ServicioAdicional)
class ServicioAdicionalAdmin(admin.ModelAdmin):
    list_display = ("nombre", "emprendimiento", "precio", "tipo_cobro", "activo")
    filter_horizontal = ("modalidades",)


admin.site.register(Actividad)
admin.site.register(Modalidad)
admin.site.register(Foto)


@admin.register(Disponibilidad)
class DisponibilidadAdmin(admin.ModelAdmin):
    list_display = ("modalidad", "fecha", "estado", "origen", "reserva")
    list_filter = ("estado", "origen")
