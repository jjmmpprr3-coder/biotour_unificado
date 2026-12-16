"""Página a la que vuelve el viajero después de crear su cuenta o iniciar sesión (p. ej., la ficha que estaba viendo)."""
from django.utils.http import url_has_allowed_host_and_scheme


def siguiente_seguro(request, valor=None):
    """Devuelve la ruta interna pedida en ?next= (o en valor) solo si es segura; si no, cadena vacía."""
    valor = valor if valor is not None else (request.POST.get('next') or request.GET.get('next') or '')
    if valor and url_has_allowed_host_and_scheme(valor, allowed_hosts={request.get_host()},
                                                 require_https=request.is_secure()) and valor.startswith('/'):
        return valor
    return ''
