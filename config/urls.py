"""Rutas del proyecto BioTour unificado.

Portal Público y Gestión (plantillas Django) + módulo de Reservas (API REST + aplicación React).
- /                       Portal público, afiliación, membresías, panel del administrador.
- /app/...                Aplicación de Reservas (React): viajeros y Espacio Emprendedor.
- /api/v1/...             API del portal (token Bearer RESERVAS_API_TOKEN).
- /api/reservas/v1/...    API del módulo de Reservas (JWT).
- /api/docs/              Documentación interactiva de la API de Reservas (Swagger).
"""
from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import include, path, re_path
from drf_spectacular.views import SpectacularAPIView, SpectacularSwaggerView

from apps.integracion import views as integracion

RESERVAS = 'api/reservas/v1/'

urlpatterns = [
    path('', include('apps.portal.urls')),
    path('cuenta/', include('apps.cuentas.urls')),
    path('afiliate/', include('apps.afiliacion.urls')),
    path('emprendimientos/', include('apps.emprendimientos.urls')),
    path('membresias/', include('apps.membresias.urls')),
    # Gestión de emprendedores (T19); va antes de 'panel/' para que Django la encuentre primero.
    path('panel/emprendimientos/', include('apps.membresias.urls_gestion')),
    # Contenido del portal (T12).
    path('panel/contenido/', include('apps.contenido.urls')),
    # Proyecto unificado: propuestas de cambio que llegan desde Reservas.
    path('panel/cambios-reservas/', include('apps.integracion.urls_panel')),
    # Calidad: reseñas por revisar, baja calificación y entrada de reseñas desde Reservas (T20 y T21).
    path('', include('apps.calidad.urls')),
    path('panel/', include('apps.panel.urls')),
    path('api/v1/', include('apps.api.urls')),
    # Módulo de Reservas (grupo Reservas).
    path(RESERVAS, include('apps.integracion.urls_api')),
    path(RESERVAS, include('apps.comun.urls')),
    path(RESERVAS, include('apps.usuarios.urls')),
    path(RESERVAS, include('apps.catalogo.urls')),
    path(RESERVAS, include('apps.reservas.urls')),
    path(RESERVAS, include('apps.emprendedor.urls')),
    path(RESERVAS, include('apps.integraciones.urls')),
    path('api/schema/', SpectacularAPIView.as_view(), name='schema'),
    path('api/docs/', SpectacularSwaggerView.as_view(url_name='schema'), name='docs'),
    # Aplicación React de Reservas.
    path('app/', integracion.aplicacion_reservas, name='app_reservas'),
    re_path(r'^app/(?P<ruta>.*)$', integracion.aplicacion_reservas),
    # Cambio de idioma del portal: español, inglés y portugués (T15).
    path('i18n/', include('django.conf.urls.i18n')),
    path('admin-django/', admin.site.urls),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
