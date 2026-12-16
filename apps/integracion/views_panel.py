"""Panel BioTour → «Cambios de fichas»: aprobar o rechazar lo que proponen los emprendedores."""
from django.contrib import messages
from django.core.exceptions import ValidationError
from django.core.files.storage import default_storage
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse
from django.views.decorators.http import require_POST

from apps.cuentas.permisos import solo_administrador
from apps.emprendedor.models import SolicitudCambio

from .cambios import resolver, resumen


@solo_administrador
def cambios(request):
    estado = request.GET.get('estado', SolicitudCambio.Estado.PENDIENTE)
    if estado not in SolicitudCambio.Estado.values:
        estado = SolicitudCambio.Estado.PENDIENTE
    filas = list(SolicitudCambio.objects.filter(estado=estado)
                 .select_related('emprendedor', 'emprendimiento', 'revisado_por')[:200])
    for s in filas:
        archivo = (s.datos_nuevos or {}).get('archivo') if s.tipo == SolicitudCambio.Tipo.FOTOGRAFIA else None
        s.foto_url = default_storage.url(archivo) if archivo else ''
    return render(request, 'panel/cambios_reservas.html', {
        'seccion': 'cambios', 'estado': estado, 'estados': SolicitudCambio.Estado.choices,
        'pendientes': SolicitudCambio.objects.filter(estado=SolicitudCambio.Estado.PENDIENTE).count(),
        'filas': [(s, resumen(s)) for s in filas],
    })


@require_POST
@solo_administrador
def cambio_resolver(request, pk):
    solicitud = get_object_or_404(SolicitudCambio, pk=pk)
    aprobar = request.POST.get('accion') == 'aprobar'
    try:
        resolver(solicitud, request.user, aprobar, request.POST.get('comentario', ''))
        messages.success(request, 'Propuesta aprobada y aplicada.' if aprobar else 'Propuesta rechazada.')
    except ValidationError as error:
        messages.error(request, ' '.join(error.messages))
    except Exception as error:  # p. ej. un dato propuesto que ya no es válido
        messages.error(request, f'No se pudo aplicar la propuesta: {error}')
    return redirect(reverse('integracion:cambios'))
