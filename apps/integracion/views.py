"""Puntos de encuentro entre el portal (Django con plantillas) y la aplicación de Reservas (React).

- /app/...                      → entrega la aplicación React compilada (static/app/index.html).
- POST auth/desde-sesion/       → si el usuario ya inició sesión en el portal, le entrega sus tokens JWT
                                  (un solo inicio de sesión para todo BioTour).
- POST auth/cerrar-sesion-portal/ → cierra también la sesión del portal.
"""
from pathlib import Path

from django.conf import settings
from django.contrib.auth import logout
from django.http import HttpResponse
from django.middleware.csrf import get_token
from django.utils.html import escape
from django.views.decorators.csrf import ensure_csrf_cookie
from rest_framework import status
from rest_framework.authentication import SessionAuthentication
from rest_framework.decorators import api_view, authentication_classes, permission_classes, throttle_classes
from rest_framework.permissions import AllowAny
from rest_framework.response import Response

from apps.usuarios.views import _tokens

PAGINA_SIN_COMPILAR = """<!doctype html><html lang="es"><head><meta charset="utf-8">
<title>BioTour</title></head><body style="font-family:sans-serif;padding:2rem">
<!-- Falta compilar la aplicación: cd frontend && npm install && npm run build -->
<h1>Esta sección se está actualizando</h1>
<p>Vuelve a intentarlo en unos minutos.</p>
<p><a href="/">Volver al inicio de BioTour</a></p></body></html>"""


@ensure_csrf_cookie
def aplicacion_reservas(request, ruta=''):
    """Entrega index.html de React para cualquier ruta bajo /app/ (React Router decide qué mostrar)."""
    indice = Path(settings.FRONTEND_DIST) / 'index.html'
    if not indice.exists():
        return HttpResponse(PAGINA_SIN_COMPILAR, status=503)
    html = indice.read_text(encoding='utf-8')
    meta = f'<meta name="csrf-token" content="{escape(get_token(request))}">'
    html = html.replace('</head>', f'{meta}</head>', 1)
    return HttpResponse(html)


@api_view(['POST'])
@authentication_classes([SessionAuthentication])  # exige el token CSRF de la página
@permission_classes([AllowAny])
@throttle_classes([])
def desde_sesion(request):
    usuario = request.user
    if not usuario.is_authenticated:
        return Response({'error': 'No hay una sesión iniciada.', 'detalle': {}},
                        status=status.HTTP_204_NO_CONTENT)
    if not usuario.is_active or getattr(usuario, 'bloqueado_en', None):
        return Response({'error': 'La cuenta no está activa.', 'detalle': {}}, status=status.HTTP_403_FORBIDDEN)
    return Response(_tokens(usuario))


@api_view(['POST'])
@authentication_classes([SessionAuthentication])
@permission_classes([AllowAny])
@throttle_classes([])
def cerrar_sesion_portal(request):
    logout(request)
    return Response(status=status.HTTP_204_NO_CONTENT)
