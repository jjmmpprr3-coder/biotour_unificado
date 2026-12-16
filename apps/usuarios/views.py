"""Autenticación, sesión y aceptación de términos (sección 9.1)."""
from django.conf import settings
from django.contrib.auth import authenticate
from django.utils import timezone
from drf_spectacular.utils import extend_schema
from rest_framework import status
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.response import Response
from rest_framework.throttling import ScopedRateThrottle
from rest_framework.views import APIView
from rest_framework_simplejwt.exceptions import TokenError
from rest_framework_simplejwt.tokens import RefreshToken

from apps.comun.actividad import registrar

from .models import PerfilEmprendedor, Usuario
from .serializers import (CambiarPasswordSerializer, LoginSerializer, MeSerializer,
                          RegistroSerializer, datos_sesion)


def _ip(request):
    return request.META.get("REMOTE_ADDR")


def _tokens(usuario):
    refresh = RefreshToken.for_user(usuario)
    return {"access": str(refresh.access_token), "refresh": str(refresh),
            "usuario": datos_sesion(usuario)}


class _Publica(APIView):
    permission_classes = [AllowAny]
    authentication_classes = []
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = "auth"


@extend_schema(tags=["auth"], request=RegistroSerializer)
class RegistroView(_Publica):
    """Registro de VIAJERO (mayor de 18, T&C y privacidad obligatorios; CP-23)."""

    def post(self, request):
        ser = RegistroSerializer(data=request.data)
        ser.is_valid(raise_exception=True)
        usuario = ser.save()
        registrar(usuario, "usuario.registrado", "usuario", usuario.id, ip=_ip(request))
        registrar(usuario, "terminos.aceptados", "usuario", usuario.id,
                  {"tipo": "viajero", "version": usuario.terminos_version}, _ip(request))
        return Response(_tokens(usuario), status=status.HTTP_201_CREATED)


@extend_schema(tags=["auth"], request=LoginSerializer)
class LoginView(_Publica):
    def post(self, request):
        ser = LoginSerializer(data=request.data)
        ser.is_valid(raise_exception=True)
        email = ser.validated_data["email"].strip().lower()
        usuario = authenticate(request, email=email, password=ser.validated_data["password"])
        if usuario is None:
            # Proyecto unificado: el portal no deja autenticar cuentas bloqueadas; aquí se informa el motivo.
            bloqueada = Usuario.objects.filter(email__iexact=email, bloqueado=True).first()
            if bloqueada and bloqueada.check_password(ser.validated_data["password"]):
                usuario = bloqueada
        if usuario is None:
            registrar(None, "login.fallido", "usuario", None, {"email_dominio":
                      email.split("@")[-1]}, _ip(request))
            return Response({"error": "Correo o contraseña incorrectos.", "detalle": {}},
                            status=status.HTTP_401_UNAUTHORIZED)
        if usuario.bloqueado or usuario.eliminado_en:
            return Response({
                "error": "Tu cuenta no está habilitada.",
                "detalle": {"motivo": [usuario.motivo_bloqueo or "Sin motivo informado."]},
                "codigo": "cuenta_bloqueada",
            }, status=status.HTTP_403_FORBIDDEN)
        usuario.ultimo_acceso = timezone.now()
        usuario.save(update_fields=["ultimo_acceso"])
        registrar(usuario, "login.exitoso", "usuario", usuario.id, ip=_ip(request))
        return Response(_tokens(usuario))


@extend_schema(tags=["auth"])
class LogoutView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        try:
            RefreshToken(request.data.get("refresh", "")).blacklist()
        except TokenError:
            pass
        return Response(status=status.HTTP_205_RESET_CONTENT)


@extend_schema(tags=["auth"])
class MeView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        return Response(datos_sesion(request.user))

    @extend_schema(request=MeSerializer)
    def patch(self, request):
        ser = MeSerializer(request.user, data=request.data, partial=True)
        ser.is_valid(raise_exception=True)
        ser.save()
        return Response(datos_sesion(request.user))


@extend_schema(tags=["auth"], request=CambiarPasswordSerializer)
class CambiarPasswordView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        ser = CambiarPasswordSerializer(data=request.data, context={"request": request})
        ser.is_valid(raise_exception=True)
        u = request.user
        u.set_password(ser.validated_data["nueva"])
        u.debe_cambiar_password = False
        u.save(update_fields=["password", "debe_cambiar_password"])
        registrar(u, "usuario.password_cambiada", "usuario", u.id, ip=_ip(request))
        return Response(_tokens(u))


@extend_schema(tags=["auth"])
class AceptarTerminosView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        tipo = request.data.get("tipo")
        version = request.data.get("version")
        if version != settings.TERMINOS_VERSION_VIGENTE:
            return Response({"error": "La versión de los términos no está vigente.",
                             "detalle": {"version": ["Versión no vigente."]}}, status=400)
        u, ahora = request.user, timezone.now()
        if tipo == "viajero" and u.rol == "VIAJERO":
            u.terminos_version, u.terminos_aceptados_en = version, ahora
            u.save(update_fields=["terminos_version", "terminos_aceptados_en"])
        elif tipo == "prestador" and u.rol == "EMPRENDEDOR":
            perfil, _ = PerfilEmprendedor.objects.get_or_create(
                usuario=u, defaults={"razon_social": u.nombre, "telefono_contacto": u.telefono,
                                     "correo_contacto": u.email})
            perfil.terminos_prestador_version = version
            perfil.terminos_prestador_aceptados_en = ahora
            perfil.save(update_fields=["terminos_prestador_version",
                                       "terminos_prestador_aceptados_en"])
        else:
            return Response({"error": "Tipo de términos no válido para tu cuenta.",
                             "detalle": {"tipo": ["No corresponde a tu rol."]}}, status=400)
        registrar(u, "terminos.aceptados", "usuario", u.id, {"tipo": tipo, "version": version},
                  _ip(request))
        return Response(datos_sesion(Usuario.objects.get(pk=u.pk)))


@extend_schema(tags=["auth"])
class CompromisoCalidadView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        u = request.user
        if u.rol != "EMPRENDEDOR" or not hasattr(u, "perfil_emprendedor"):
            return Response({"error": "Solo para prestadores.", "detalle": {}}, status=403)
        if request.data.get("acepta") is not True:
            return Response({"error": "Debes declarar que leíste los estándares de calidad.",
                             "detalle": {"acepta": ["Obligatorio."]}}, status=400)
        perfil = u.perfil_emprendedor
        perfil.compromiso_calidad_aceptado_en = timezone.now()
        perfil.save(update_fields=["compromiso_calidad_aceptado_en"])
        registrar(u, "compromiso_calidad.aceptado", "usuario", u.id, ip=_ip(request))
        return Response(datos_sesion(Usuario.objects.get(pk=u.pk)))
