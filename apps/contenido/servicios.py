"""
Contenido del portal que administra BioTour (HU-05).

La portada muestra el video y las fotos oficiales de BioTour (archivos reales, guardados en la nube),
los emprendimientos destacados y los próximos eventos de la provincia.
"""
from django.db.models import F, Q
from django.utils import timezone

from apps.emprendimientos.models import EstadoEmprendimiento, Emprendimiento, TipoMedio

from .models import ContenidoPortal, Evento, SeccionContenido

MAX_DESTACADOS = 6
MAX_EVENTOS = 4


def video_portada():
    return (ContenidoPortal.objects.filter(seccion=SeccionContenido.PORTADA, tipo=TipoMedio.VIDEO, activo=True)
            .order_by('orden').first())


def fotos_portada():
    return list(ContenidoPortal.objects.filter(seccion=SeccionContenido.PORTADA, tipo=TipoMedio.FOTO, activo=True)
                .order_by('orden'))


def destacados():
    return list(Emprendimiento.objects.filter(destacado=True, estado=EstadoEmprendimiento.PUBLICADO)
                .select_related('comuna', 'categoria').order_by('nombre')[:MAX_DESTACADOS])


def emprendimientos_portada():
    """Destacados primero y luego otros publicados (mejor calificados), hasta completar la fila del inicio."""
    lista = destacados()
    if len(lista) < MAX_DESTACADOS:
        lista += list(Emprendimiento.objects.filter(estado=EstadoEmprendimiento.PUBLICADO)
                      .exclude(pk__in=[e.pk for e in lista]).select_related('comuna', 'categoria')
                      .order_by(F('calificacion_promedio').desc(nulls_last=True), 'nombre')[:MAX_DESTACADOS - len(lista)])
    return lista


def proximos_eventos():
    hoy = timezone.localdate()
    return list(Evento.objects.filter(publicado=True)
                .filter(Q(fecha_fin__gte=hoy) | Q(fecha_fin__isnull=True, fecha_inicio__gte=hoy))
                .select_related('comuna').order_by('fecha_inicio')[:MAX_EVENTOS])


# Fotos de las tarjetas del inicio (static/img/portal). BioTour puede cambiarlas reemplazando los archivos.
FOTO_INTERES = {'Naturaleza': 4, 'Aventura': 7, 'Gastronomía': 6, 'Cultura local': 3, 'Vida de campo': 2,
                'Fotografía': 8}
FOTO_COMUNA = {'Antuco': 1, 'Alto Biobío': 0, 'Santa Bárbara': 7, 'Los Ángeles': 5, 'Quilleco': 3}
MAX_DESTINOS = 6


def intereses_portada():
    from apps.catalogos.models import Interes
    lista = list(Interes.objects.order_by('id_interes'))
    for i, interes in enumerate(lista):
        interes.foto = f"img/portal/foto-{FOTO_INTERES.get(interes.nombre, i % 10)}.jpg"
    return lista


def destinos():
    """Comunas de la primera etapa de BioTour con su sector principal (Destinos de la provincia)."""
    from apps.catalogos.models import Comuna
    lista = list(Comuna.objects.filter(activa=True, etapa=1).order_by('id_comuna')[:MAX_DESTINOS])
    for i, comuna in enumerate(lista):
        comuna.foto = f"img/portal/foto-{FOTO_COMUNA.get(comuna.nombre, (i + 5) % 10)}.jpg"
    return lista


def portada():
    from apps.emprendimientos.forms import FiltroBusquedaForm
    from apps.emprendimientos.precios import PRESUPUESTOS, con_precio_y_rango
    return {'video': video_portada(), 'fotos': fotos_portada(), 'destacados': con_precio_y_rango(emprendimientos_portada()),
            'eventos': proximos_eventos(), 'intereses': intereses_portada(), 'destinos': destinos(),
            'presupuestos': PRESUPUESTOS, 'comunas': FiltroBusquedaForm().fields['comuna'].queryset,
            'personas': range(1, 11)}
