"""Catálogo público (sección 9.2): sin sesión."""
from datetime import timedelta

from django.db.models import Prefetch
from django.shortcuts import get_object_or_404
from django.utils import timezone
from django.utils.dateparse import parse_date
from drf_spectacular.utils import extend_schema
from rest_framework.generics import ListAPIView, RetrieveAPIView
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView

from apps.calificaciones.models import Evaluacion
from apps.comun.constantes import Comuna, PoliticaCancelacion
from apps.comun.paginacion import PaginacionCatalogo
from apps.reservas.services import POLITICAS_DESCRIPCION

from .filters import filtrar
from .models import Actividad, Disponibilidad, Emprendimiento, Foto, Modalidad, ServicioAdicional
from .serializers import EmprendimientoDetalleSerializer, EmprendimientoListaSerializer


def _publicados():
    return Emprendimiento.objects.filter(estado="PUBLICADO")


def _opciones(choices):
    return [{"valor": v, "nombre": n} for v, n in choices]


class _Publica:
    permission_classes = [AllowAny]
    authentication_classes = []


@extend_schema(tags=["catalogo"])
class CatalogosView(_Publica, APIView):
    def get(self, request):
        return Response({
            "comunas": _opciones(Comuna.choices),
            "categorias": _opciones(Emprendimiento.Categoria.choices),
            "tipos": _opciones(Emprendimiento.Tipo.choices),
            "actividades": [{"valor": a.id, "nombre": a.nombre}
                            for a in Actividad.objects.filter(activo=True)],
            "tipos_precio": _opciones(Modalidad.TipoPrecio.choices),
            "tipos_cobro": _opciones(ServicioAdicional.TipoCobro.choices),
            "politicas": [{"valor": v, **POLITICAS_DESCRIPCION[v]}
                          for v in PoliticaCancelacion.values],
        })


@extend_schema(tags=["catalogo"])
class EmprendimientosView(_Publica, ListAPIView):
    serializer_class = EmprendimientoListaSerializer
    pagination_class = PaginacionCatalogo
    filter_backends = []

    def get_queryset(self):
        qs = _publicados().prefetch_related("fotos", "modalidades")
        return filtrar(qs, self.request.query_params)


@extend_schema(tags=["catalogo"])
class EmprendimientoDetalleView(_Publica, RetrieveAPIView):
    serializer_class = EmprendimientoDetalleSerializer

    def get_queryset(self):
        return _publicados().prefetch_related(
            "actividades",
            Prefetch("fotos", queryset=Foto.objects.order_by("-es_portada", "orden")),
            Prefetch("modalidades", queryset=Modalidad.objects.prefetch_related("fotos")),
            Prefetch("adicionales",
                     queryset=ServicioAdicional.objects.prefetch_related("modalidades")))


def nombre_abreviado(nombre):
    partes = (nombre or "").split()
    if not partes:
        return "Viajero"
    return partes[0] + (f" {partes[1][0]}." if len(partes) > 1 else "")


@extend_schema(tags=["catalogo"])
class EvaluacionesPublicasView(_Publica, ListAPIView):
    pagination_class = PaginacionCatalogo
    filter_backends = []

    def get_queryset(self):
        emp = get_object_or_404(_publicados(), pk=self.kwargs["pk"])
        return (Evaluacion.objects.filter(emprendimiento=emp, estado_moderacion="PUBLICADA")
                .select_related("viajero", "reserva__modalidad"))

    def list(self, request, *args, **kwargs):
        evaluaciones = list(self.get_queryset())
        datos = [{
            "id": e.id,
            "viajero": nombre_abreviado(e.viajero.nombre),
            "modalidad": e.reserva.modalidad.nombre,
            "calificacion_general": e.calificacion_general,
            "comentario": e.comentario,
            "fecha": e.creada_en.date(),
            "respuesta": e.respuesta_prestador if e.respuesta_estado == "PUBLICADA" else "",
        } for e in evaluaciones]
        datos += self._resenas_de_la_ficha(evaluaciones)
        datos.sort(key=lambda d: d["fecha"], reverse=True)
        return self.get_paginated_response(self.paginate_queryset(datos))

    def _resenas_de_la_ficha(self, evaluaciones):
        """Reseñas publicadas en la ficha de BioTour que no vienen de una evaluación de esta lista
        (el viajero ve las mismas opiniones en la ficha y al reservar)."""
        emp = get_object_or_404(_publicados(), pk=self.kwargs["pk"])
        if not emp.ficha_portal_id:
            return []
        from apps.calidad.models import Resena
        ya = {f"RES-{e.reserva_id}" for e in evaluaciones}
        return [{
            "id": f"r{r.pk}",
            "viajero": nombre_abreviado(r.nombre_viajero),
            "modalidad": "",
            "calificacion_general": r.calificacion,
            "comentario": r.comentario,
            "fecha": (r.fecha_moderacion or r.fecha_recepcion).date(),
            "respuesta": "",
        } for r in Resena.objects.filter(emprendimiento_id=emp.ficha_portal_id, estado="PUBLICADA")
          if r.id_reserva_externa not in ya]


@extend_schema(tags=["catalogo"])
class DisponibilidadView(_Publica, APIView):
    """Días NO disponibles de una modalidad (bloqueados o reservados)."""

    def get(self, request, pk):
        modalidad = get_object_or_404(Modalidad, pk=pk, activo=True,
                                      emprendimiento__estado="PUBLICADO")
        hoy = timezone.localdate()
        desde = parse_date(request.query_params.get("desde") or "") or hoy
        hasta = parse_date(request.query_params.get("hasta") or "") or desde + timedelta(days=90)
        hasta = min(hasta, desde + timedelta(days=366))
        fechas = (Disponibilidad.objects.filter(modalidad=modalidad, fecha__gte=desde,
                                                fecha__lte=hasta)
                  .values_list("fecha", flat=True))
        return Response({"modalidad_id": modalidad.id, "desde": desde, "hasta": hasta,
                         "no_disponibles": list(fechas)})
