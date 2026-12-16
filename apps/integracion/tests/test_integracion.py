"""Pruebas de la unión Portal + Reservas: ficha vinculada, reseñas, propuestas de cambio y sesión única."""
from datetime import timedelta, time

import pytest
from django.test import Client

from apps.calidad.models import Resena
from apps.calidad.resenas import publicar, rechazar
from apps.calificaciones.models import Evaluacion
from apps.catalogo.models import Emprendimiento as Oferta
from apps.cuentas.models import Usuario
from apps.emprendedor.cambios import proponer
from apps.emprendedor.models import SolicitudCambio
from apps.integracion.cambios import resolver
from apps.integracion.vinculo import vincular
from apps.reservas.models import Reserva
from apps.usuarios.models import PerfilEmprendedor

CLAVE = "Clave.Segura.2026"


@pytest.fixture
def admin(db):
    return Usuario.objects.create_superuser("admin@biotour.cl", "Catalina Admin", CLAVE)


@pytest.fixture
def ficha(camping):
    return vincular(Oferta.objects.get(pk=camping.pk))


def _evaluar(viajero, sitio, hoy, estrellas=5):
    reserva = Reserva.objects.create(
        viajero=viajero, modalidad=sitio, fecha_inicio=hoy - timedelta(days=3), fecha_fin=hoy - timedelta(days=1),
        cantidad_personas=1, precio_unitario=1, tipo_precio="POR_NOCHE", politica_cancelacion="MODERADA",
        hora_inicio_servicio=time(15), subtotal_modalidad=1, total_estimado=1, estado="FINALIZADA")
    return Evaluacion.objects.create(reserva=reserva, emprendimiento=sitio.emprendimiento, viajero=viajero,
                                     calificacion_general=estrellas, comentario="Excelente atención")


def test_vincular_crea_la_ficha_formal_del_portal(ficha, camping):
    camping.refresh_from_db()
    assert camping.ficha_portal_id == ficha.pk
    assert ficha.es_formal and ficha.estado == "PUBLICADO" and ficha.nombre == "Camping Ribera"
    assert ficha.comuna.nombre == "Santa Bárbara" and ficha.categoria.nombre == "Hospedaje"
    assert vincular(camping) == ficha  # no duplica


def test_oferta_nueva_se_vincula_sola(emprendedor, django_capture_on_commit_callbacks):
    with django_capture_on_commit_callbacks(execute=True):
        oferta = Oferta.objects.create(emprendedor=emprendedor, nombre="Canopy Antuco", descripcion="Altura",
                                       tipo="EXPERIENCIA", categoria="CANOPY", comuna="ANTUCO")
    oferta.refresh_from_db()
    assert oferta.ficha_portal is not None and oferta.ficha_portal.estado == "OCULTO"
    oferta.estado = "PUBLICADO"
    oferta.save()
    oferta.ficha_portal.refresh_from_db()
    assert oferta.ficha_portal.estado == "PUBLICADO"


def test_evaluacion_llega_al_portal_y_la_moderacion_vuelve(ficha, viajero, sitio, hoy, admin):
    ev = _evaluar(viajero, sitio, hoy)
    resena = Resena.objects.get(id_reserva_externa=f"RES-{ev.reserva_id}")
    assert resena.estado == "PENDIENTE" and resena.emprendimiento == ficha and resena.nombre_viajero == "Alex"
    publicar(resena, admin)
    ev.refresh_from_db()
    sitio.emprendimiento.refresh_from_db()
    ficha.refresh_from_db()
    assert ev.estado_moderacion == "PUBLICADA" and ev.moderada_por == admin
    assert sitio.emprendimiento.cantidad_evaluaciones == 1 and ficha.total_resenas == 1


def test_resena_rechazada_en_el_portal_rechaza_la_evaluacion(ficha, viajero, sitio, hoy, admin):
    ev = _evaluar(viajero, sitio, hoy, 1)
    rechazar(Resena.objects.get(id_reserva_externa=f"RES-{ev.reserva_id}"), admin, "Datos personales")
    ev.refresh_from_db()
    assert ev.estado_moderacion == "RECHAZADA" and ev.motivo_moderacion == "Datos personales"


def test_aprobar_propuesta_de_informacion_la_aplica(camping, emprendedor, admin, ficha):
    pk = proponer(emprendedor, camping, "INFORMACION_PUBLICA", {"nombre": "Camping Ribera del Biobío"})
    resolver(SolicitudCambio.objects.get(pk=pk), admin, True)
    camping.refresh_from_db()
    ficha.refresh_from_db()
    assert camping.nombre == "Camping Ribera del Biobío" and ficha.nombre == "Camping Ribera del Biobío"


def test_datos_bancarios_se_aplican_sin_mostrarse(camping, emprendedor, admin):
    pk = proponer(emprendedor, camping, "DATOS_BANCARIOS", {"numero_cuenta": "999888"})
    c = Client()
    c.force_login(admin)
    pagina = c.get("/panel/cambios-reservas/").content.decode()
    assert "999888" not in pagina and "dato protegido" in pagina
    c.post(f"/panel/cambios-reservas/{pk}/resolver/", {"accion": "aprobar"})
    assert PerfilEmprendedor.objects.get(usuario=emprendedor).numero_cuenta == "999888"


def test_rechazar_exige_motivo(camping, emprendedor, admin):
    pk = proponer(emprendedor, camping, "INFORMACION_PUBLICA", {"sector": "Río"})
    with pytest.raises(Exception):
        resolver(SolicitudCambio.objects.get(pk=pk), admin, False, "")


def test_sesion_del_portal_entrega_tokens_de_reservas(viajero):
    c = Client(enforce_csrf_checks=True)
    assert c.post("/api/reservas/v1/auth/desde-sesion/").status_code in (204, 403)
    c.force_login(viajero)
    pagina = c.get("/app/")
    token = c.cookies["csrftoken"].value
    r = c.post("/api/reservas/v1/auth/desde-sesion/", HTTP_X_CSRFTOKEN=token)
    assert r.status_code == 200 and r.json()["usuario"]["rol"] == "VIAJERO" and r.json()["access"]
    assert pagina.status_code in (200, 503)


def test_api_del_portal_sigue_con_su_token(client):
    assert client.get("/api/v1/emprendimientos/").status_code in (401, 403)


def test_ficha_formal_aprobada_en_el_portal_crea_oferta_en_borrador(admin, django_capture_on_commit_callbacks):
    from apps.panel.servicios import aprobar_solicitud
    from apps.panel.tests import crear_solicitud
    with django_capture_on_commit_callbacks(execute=True):
        ficha = aprobar_solicitud(crear_solicitud(situacion_tributaria="CON_INICIO"), admin, "FORMAL",
                                  inicio_verificado=True)
    oferta = Oferta.objects.get(ficha_portal=ficha)
    assert oferta.estado == "BORRADOR" and oferta.emprendedor == ficha.emprendedor
    ficha.refresh_from_db()
    assert ficha.estado == "PUBLICADO"  # el borrador no oculta la ficha del portal
    assert PerfilEmprendedor.objects.filter(usuario=ficha.emprendedor).exists()


def test_presupuesto_filtra_por_el_precio_de_reservas(ficha, sitio, camping):
    from apps.emprendimientos.busqueda import buscar
    camping.recalcular_precio_desde()  # 12.000 por persona/noche
    assert ficha in list(buscar(presupuesto=30000))
    sitio.precio = 90000
    sitio.save()
    camping.recalcular_precio_desde()
    assert ficha not in list(buscar(presupuesto=50000))
    assert ficha in list(buscar())


def test_ficha_vinculada_recibe_intereses_y_aparece_en_descubrir(ficha):
    from apps.catalogos.models import Interes
    from apps.emprendimientos.descubrir import recomendar
    assert set(ficha.intereses.values_list('nombre', flat=True)) == {'Naturaleza', 'Vida de campo', 'Aventura'}
    vida = Interes.objects.get(nombre='Vida de campo')
    assert ficha in recomendar([vida], tipo='ALOJAMIENTO')
    assert ficha not in recomendar([vida], tipo='EXPERIENCIA')


def test_ficha_vinculada_tiene_membresia_y_se_puede_gestionar(ficha, admin):
    from apps.membresias.models import Suscripcion as Membresia
    assert Membresia.objects.filter(emprendimiento=ficha).exists()
    Membresia.objects.filter(emprendimiento=ficha).delete()
    c = Client()
    c.force_login(admin)
    assert c.get(f"/panel/emprendimientos/{ficha.pk}/").status_code == 200
    assert Membresia.objects.filter(emprendimiento=ficha).exists()
