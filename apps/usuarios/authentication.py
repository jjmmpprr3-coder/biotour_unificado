"""JWT que revisa el bloqueo en CADA petición (sección 3.4, CP-15)."""
from rest_framework.exceptions import AuthenticationFailed
from rest_framework_simplejwt.authentication import JWTAuthentication


class JWTConBloqueo(JWTAuthentication):
    def get_user(self, validated_token):
        usuario = super().get_user(validated_token)
        if usuario.bloqueado or usuario.eliminado_en:
            raise AuthenticationFailed("Tu cuenta no está habilitada.", code="cuenta_bloqueada")
        return usuario
