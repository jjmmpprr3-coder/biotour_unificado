from django.urls import path

from . import views

urlpatterns = [
    path('auth/desde-sesion/', views.desde_sesion, name='auth_desde_sesion'),
    path('auth/cerrar-sesion-portal/', views.cerrar_sesion_portal, name='auth_cerrar_sesion_portal'),
]
