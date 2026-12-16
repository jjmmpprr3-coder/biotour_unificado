"""Planes del emprendedor y solicitud de cambio de plan."""
from datetime import timedelta

import pytest
from django.utils import timezone

from apps.emprendedor.models import SolicitudCambio
from apps.suscripciones.models import Plan, Suscripcion

pytestmark = pytest.mark.django_db
E = "/api/reservas/v1/emprendedor"


@pytest.fixture
def planes(db):
    return [
        Plan.objects.create(nombre="Presencia Digital", precio_mensual=24990, orden=1,
                            descripcion="Visible",
                            beneficios="Perfil completo: fotos\nSin comisión: 0 %"),
        Plan.objects.create(nombre="Impulso BioTour", precio_mensual=119990, orden=2),
        Plan.objects.create(nombre="BioTour a tu Medida", precio_mensual=None, orden=3),
    ]


@pytest.fixture
def suscrito(emprendedor, planes):
    hoy = timezone.localdate()
    return Suscripcion.objects.create(emprendedor=emprendedor, plan=planes[0],
                                      precio_acordado=24990, fecha_activacion=hoy,
                                      dia_renovacion=hoy.day,
                                      proximo_vencimiento=hoy + timedelta(days=30))


def test_lista_tres_planes_con_actual(cliente_emprendedor, suscrito, planes):
    r = cliente_emprendedor.get(f"{E}/planes/")
    assert [p["nombre"] for p in r.data["planes"]] == [p.nombre for p in planes]
    assert r.data["planes"][0]["es_actual"] is True
    assert r.data["planes"][0]["beneficios"][0] == {"titulo": "Perfil completo",
                                                    "detalle": "Fotos"}
    assert r.data["planes"][2]["a_convenir"] is True
    assert r.data["solicitud_pendiente"] is None


def test_solicitar_cambio_queda_pendiente_y_no_cambia_el_plan(cliente_emprendedor, suscrito,
                                                              planes):
    r = cliente_emprendedor.post(f"{E}/suscripcion/cambiar-plan/",
                                 {"plan_id": planes[1].id, "comentario": "Quiero videos"},
                                 format="json")
    assert r.status_code == 201 and r.data["solicitud_pendiente"]["plan"] == "Impulso BioTour"
    suscrito.refresh_from_db()
    assert suscrito.plan_id == planes[0].id  # lo aplica el admin al registrar el pago
    s = SolicitudCambio.objects.get(tipo="CAMBIO_PLAN")
    assert s.datos_actuales["plan"] == "Presencia Digital"
    # una nueva solicitud reemplaza a la anterior
    cliente_emprendedor.post(f"{E}/suscripcion/cambiar-plan/", {"plan_id": planes[2].id},
                             format="json")
    assert SolicitudCambio.objects.filter(tipo="CAMBIO_PLAN", estado="PENDIENTE").count() == 1
    assert cliente_emprendedor.delete(f"{E}/suscripcion/cambiar-plan/").status_code == 204
    assert cliente_emprendedor.get(f"{E}/planes/").data["solicitud_pendiente"] is None


def test_no_se_puede_pedir_el_mismo_plan_ni_uno_inexistente(cliente_emprendedor, suscrito,
                                                            planes):
    r = cliente_emprendedor.post(f"{E}/suscripcion/cambiar-plan/", {"plan_id": planes[0].id},
                                 format="json")
    assert r.status_code == 400 and "plan_id" in r.data["detalle"]
    r = cliente_emprendedor.post(f"{E}/suscripcion/cambiar-plan/", {"plan_id": 9999},
                                 format="json")
    assert r.status_code == 400


def test_sin_suscripcion_puede_solicitar_plan(cliente_emprendedor, planes):
    assert cliente_emprendedor.get(f"{E}/suscripcion/").data is None
    r = cliente_emprendedor.post(f"{E}/suscripcion/cambiar-plan/", {"plan_id": planes[0].id},
                                 format="json")
    assert r.status_code == 201


def test_no_renovar_y_retomar(cliente_emprendedor, suscrito):
    r = cliente_emprendedor.post(f"{E}/suscripcion/no-renovar/")
    assert r.data["renovacion_automatica"] is False
    r = cliente_emprendedor.post(f"{E}/suscripcion/renovar/")
    assert r.data["renovacion_automatica"] is True
    suscrito.refresh_from_db()
    assert suscrito.cancelacion_solicitada_en is None


def test_viajero_no_ve_planes(cliente_viajero):
    assert cliente_viajero.get(f"{E}/planes/").status_code == 403
