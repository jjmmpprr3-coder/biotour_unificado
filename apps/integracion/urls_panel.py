from django.urls import path

from . import views_panel

app_name = 'integracion'

urlpatterns = [
    path('', views_panel.cambios, name='cambios'),
    path('<int:pk>/resolver/', views_panel.cambio_resolver, name='cambio_resolver'),
]
