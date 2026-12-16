from django.apps import AppConfig


class IntegracionConfig(AppConfig):
    """Puntos de encuentro entre el Portal Público y Gestión y el módulo de Reservas."""
    default_auto_field = 'django.db.models.BigAutoField'
    name = 'apps.integracion'
    verbose_name = 'Integración Portal + Reservas'

    def ready(self):
        from . import senales  # noqa: F401
