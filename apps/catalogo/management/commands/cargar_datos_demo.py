"""Carga datos de demostración (Fase 1). Uso:  python manage.py cargar_datos_demo [--borrar]

Contraseña de todas las cuentas demo: variable DEMO_PASSWORD del .env.
Fechas relativas a hoy, para que siempre haya reservas futuras y finalizadas.
"""
import io
from datetime import time, timedelta

from django.conf import settings
from django.core.files.base import ContentFile
from django.core.management.base import BaseCommand, CommandError
from django.db import transaction
from django.utils import timezone

from apps.calificaciones.models import Evaluacion
from apps.calificaciones.services import recalcular_emprendimiento
from apps.catalogo.models import (Actividad, Disponibilidad, Emprendimiento, Foto, Modalidad,
                                  ServicioAdicional)
from apps.integraciones.models import CalendarioIcs
from apps.reservas.models import Reserva, ReservaAdicional
from apps.reservas.services import calcular_total
from apps.suscripciones.models import PagoSuscripcion, Plan, Suscripcion
from apps.usuarios.models import PerfilEmprendedor, Usuario

ACTIVIDADES = ["Trekking", "Pesca", "Kayak", "Avistamiento de aves", "Termas",
               "Cabalgata", "Canopy", "Fogata", "Gastronomía local", "Río y playa"]

# (nombre, precio mensual o None = "a convenir", descripción, beneficios "Título: detalle")
PLANES = [
    ("Presencia Digital", 24990,
     "Tu emprendimiento visible, reservable y siempre disponible en BioTour.",
     "Perfil completo: galería de fotos, descripción, servicios, ubicación y más.\n"
     "Gestiona tus reservas: recibe, confirma y administra tus reservas desde tu calendario.\n"
     "Mayor visibilidad: sé parte de la red turística de BioTour y llega a más viajeros.\n"
     "Sin costo de comisión: recibe el 100 % del valor de tus reservas."),
    ("Impulso BioTour", 119990,
     "Presencia en la plataforma + difusión mensual para atraer más reservas y visitantes.",
     "Todo lo del Plan 1: tu perfil, gestión de reservas, calendario y 0 % de comisión.\n"
     "1 video mensual: producción y difusión de tu emprendimiento en las redes de BioTour "
     "(Instagram, Facebook, YouTube y TikTok).\n"
     "Mayor alcance y reservas: aumenta tu visibilidad, genera confianza y atrae más clientes."),
    ("BioTour a tu Medida", None,
     "Una solución integral, flexible y personalizada para potenciar al máximo tu "
     "emprendimiento.",
     "Estrategia personalizada: diseñamos junto a ti un plan según tus objetivos y temporada.\n"
     "Mayor producción audiovisual: más videos, reels o coberturas especiales (según tus "
     "necesidades).\n"
     "Campañas de alto impacto: difusión destacada en la plataforma y en nuestras redes.\n"
     "Acompañamiento continuo: asesoría estratégica y seguimiento para mejorar tus resultados."),
]

COLORES = {"CABANAS": (79, 107, 74), "CANOPY": (240, 134, 46), "CAMPING": (143, 165, 132)}


def imagen_demo(color, texto):
    """JPG de color sólido con el nombre (marcador de posición hasta tener fotos reales)."""
    from PIL import Image, ImageDraw

    img = Image.new("RGB", (1200, 800), color)
    ImageDraw.Draw(img).text((40, 720), texto, fill=(250, 251, 221))
    buffer = io.BytesIO()
    img.save(buffer, format="JPEG", quality=80)
    return ContentFile(buffer.getvalue(), name="demo.jpg")


class Command(BaseCommand):
    help = "Carga usuarios, emprendimientos, reservas y evaluaciones de demostración."

    def add_arguments(self, parser):
        parser.add_argument("--borrar", action="store_true",
                            help="Borra los datos demo anteriores antes de cargar.")

    @transaction.atomic
    def handle(self, *args, **opts):
        password = getattr(settings, "DEMO_PASSWORD", "")
        if not password:
            raise CommandError("Define DEMO_PASSWORD en el .env antes de cargar los datos demo.")
        if opts["borrar"]:
            self._borrar()
        elif Usuario.objects.filter(email__endswith="@demo.biotour.cl").exists():
            raise CommandError("Ya hay datos demo. Usa --borrar para recargarlos.")

        self.hoy = timezone.localdate()
        self.password = password
        actividades = {n: Actividad.objects.get_or_create(nombre=n)[0] for n in ACTIVIDADES}
        planes = self._planes()

        admin = self._usuario("admin@demo.biotour.cl", "Administración BioTour", "ADMINISTRADOR",
                              is_staff=True, is_superuser=True)
        viajero1 = self._usuario("alex@demo.biotour.cl", "Alex Valdés", "VIAJERO",
                                 telefono="+56911111111")
        viajero2 = self._usuario("camila@demo.biotour.cl", "Camila Rojas", "VIAJERO")

        cabanas = self._emprendimiento_cabanas(actividades)
        canopy = self._emprendimiento_canopy(actividades)
        camping = self._emprendimiento_camping(actividades)

        for emp, plan in ((cabanas, planes[1]), (canopy, planes[0]), (camping, planes[0])):
            self._suscripcion(emp.emprendedor, plan, admin)
            CalendarioIcs.objects.get_or_create(emprendimiento=emp)

        self._reservas_y_evaluaciones(cabanas, canopy, camping, viajero1, viajero2)

        self.stdout.write(self.style.SUCCESS(
            "Datos demo cargados. Cuentas (contraseña = DEMO_PASSWORD del .env):\n"
            "  admin@demo.biotour.cl (ADMIN)\n"
            "  cabanas@demo.biotour.cl, canopy@demo.biotour.cl, camping@demo.biotour.cl "
            "(EMPRENDEDOR)\n"
            "  alex@demo.biotour.cl, camila@demo.biotour.cl (VIAJERO)"))

    # --- Ayudantes --------------------------------------------------------------
    def _borrar(self):
        demo = Usuario.objects.filter(email__endswith="@demo.biotour.cl")
        self._borrar_portal(demo)
        Evaluacion.objects.filter(viajero__in=demo).delete()
        Reserva.objects.filter(viajero__in=demo).delete()
        for emp in Emprendimiento.objects.filter(emprendedor__in=demo):
            for foto in emp.fotos.all():
                foto.imagen.delete(save=False)
            emp.delete()
        PagoSuscripcion.objects.filter(suscripcion__emprendedor__in=demo).delete()
        Suscripcion.objects.filter(emprendedor__in=demo).delete()
        demo.delete()

    @staticmethod
    def _borrar_portal(demo):
        """Proyecto unificado: borra también las fichas del portal creadas para los emprendedores demo."""
        from apps.afiliacion.models import SolicitudAfiliacion
        from apps.calidad.models import Resena
        from apps.emprendimientos.models import Emprendimiento as Ficha
        from apps.membresias.models import PagoMembresia
        from apps.membresias.models import Suscripcion as Membresia
        reservas = Reserva.objects.filter(viajero__in=demo).values_list("id", flat=True)
        Resena.objects.filter(id_reserva_externa__in=[f"RES-{r}" for r in reservas]).delete()
        fichas = Ficha.objects.filter(emprendedor__in=demo)
        solicitudes = list(fichas.values_list("solicitud_id", flat=True))
        Emprendimiento.objects.filter(ficha_portal__in=fichas).update(ficha_portal=None)
        PagoMembresia.objects.filter(suscripcion__emprendimiento__in=fichas).delete()
        Membresia.objects.filter(emprendimiento__in=fichas).delete()
        fichas.delete()
        SolicitudAfiliacion.objects.filter(pk__in=solicitudes).delete()

    def _usuario(self, email, nombre, rol, **extra):
        ahora = timezone.now()
        u = Usuario.objects.create_user(
            email=email, password=self.password, nombre=nombre, rol=rol,
            declara_mayor_edad=True, terminos_version=settings.TERMINOS_VERSION_VIGENTE,
            terminos_aceptados_en=ahora, privacidad_aceptada_en=ahora,
            correo_verificado=True, acepta_terminos=True, fecha_aceptacion_terminos=ahora,  # proyecto unificado
            **extra)
        return u

    def _emprendedor(self, email, nombre, razon_social, telefono):
        u = self._usuario(email, nombre, "EMPRENDEDOR")
        ahora = timezone.now()
        PerfilEmprendedor.objects.create(
            usuario=u, razon_social=razon_social, telefono_contacto=telefono,
            correo_contacto=email, banco="BancoEstado", tipo_cuenta="Cuenta vista / RUT",
            numero_cuenta="12345678", titular=nombre, rut_titular="11.111.111-1",
            terminos_prestador_version=settings.TERMINOS_VERSION_VIGENTE,
            terminos_prestador_aceptados_en=ahora, compromiso_calidad_aceptado_en=ahora)
        return u

    def _foto(self, emp, texto, modalidad=None, portada=False, orden=0):
        foto = Foto(emprendimiento=emp, modalidad=modalidad, texto_alternativo=texto,
                    es_portada=portada, orden=orden)
        foto.imagen.save("demo.jpg", imagen_demo(COLORES[emp.categoria], texto), save=False)
        foto.save()

    def _planes(self):
        planes = []
        for orden, (nombre, precio, descripcion, beneficios) in enumerate(PLANES, start=1):
            plan, _ = Plan.objects.update_or_create(
                nombre=nombre, defaults={"precio_mensual": precio, "descripcion": descripcion,
                                         "beneficios": beneficios, "orden": orden,
                                         "activo": True})
            planes.append(plan)
        return planes

    def _suscripcion(self, emprendedor, plan, admin):
        activacion = self.hoy - timedelta(days=20)
        s = Suscripcion.objects.create(
            emprendedor=emprendedor, plan=plan, precio_acordado=plan.precio_mensual or 0,
            fecha_activacion=activacion, dia_renovacion=activacion.day,
            proximo_vencimiento=activacion + timedelta(days=30))
        PagoSuscripcion.objects.create(
            suscripcion=s, periodo_desde=activacion, periodo_hasta=s.proximo_vencimiento,
            monto=s.precio_acordado, fecha_pago=activacion, registrado_por=admin)

    # --- Emprendimientos --------------------------------------------------------
    def _emprendimiento_cabanas(self, act):
        emp_user = self._emprendedor("cabanas@demo.biotour.cl", "Rosa Fuentealba",
                                     "Cabañas Bosque Nativo SpA", "+56922222222")
        emp = Emprendimiento.objects.create(
            emprendedor=emp_user, nombre="Cabañas Bosque Nativo",
            descripcion="Complejo de cabañas rodeado de bosque nativo, a pasos del río.",
            tipo="ALOJAMIENTO", categoria="CABANAS", comuna="SANTA_JUANA",
            sector="Sector Tanahuillín", direccion_exacta="Camino a Tanahuillín km 4,5",
            latitud=-37.17, longitud=-72.94,
            indicaciones_acceso="Desde la plaza de Santa Juana, 4,5 km por camino de ripio.",
            incluye="Ropa de cama, toallas, leña para la estufa, estacionamiento.",
            no_incluye="Alimentación (salvo desayuno adicional).",
            normas="No se permiten fiestas. Silencio desde las 23:00.",
            politica_cancelacion="MODERADA", accesible=True,
            accesibilidad_detalle="Cabaña 2p con rampa y baño adaptado.", estado="PUBLICADO")
        emp.actividades.set([act["Trekking"], act["Fogata"], act["Río y playa"]])
        mods = []
        for orden, (personas, precio) in enumerate([(2, 45000), (4, 65000), (6, 85000),
                                                    (8, 110000)]):
            mods.append(Modalidad.objects.create(
                emprendimiento=emp, nombre=f"Cabaña {personas} personas",
                descripcion=f"Cabaña equipada para {personas} personas con cocina y terraza.",
                precio=precio, tipo_precio="POR_NOCHE", capacidad_minima=1,
                capacidad_maxima=personas, orden=orden))
        tinaja = ServicioAdicional.objects.create(
            emprendimiento=emp, nombre="Tinaja caliente", precio=15000,
            tipo_cobro="POR_RESERVA")
        desayuno = ServicioAdicional.objects.create(
            emprendimiento=emp, nombre="Desayuno campestre", precio=5000,
            tipo_cobro="POR_PERSONA_NOCHE")
        tinaja.modalidades.set(mods)
        desayuno.modalidades.set(mods)
        self._foto(emp, "Cabañas Bosque Nativo entre árboles", portada=True)
        for i, m in enumerate(mods):
            self._foto(emp, f"Interior {m.nombre}", modalidad=m, orden=i + 1)
        return emp

    def _emprendimiento_canopy(self, act):
        emp_user = self._emprendedor("canopy@demo.biotour.cl", "Diego Muñoz",
                                     "Aventura Antuco Ltda.", "+56933333333")
        emp = Emprendimiento.objects.create(
            emprendedor=emp_user, nombre="Canopy Valle de Antuco",
            descripcion="Circuitos de canopy sobre el bosque con vista al volcán Antuco.",
            tipo="EXPERIENCIA", categoria="CANOPY", comuna="ANTUCO", sector="Ruta Q-45",
            direccion_exacta="Ruta Q-45 km 82", indicaciones_acceso="Portón verde a la derecha.",
            requisitos_participacion="Edad mínima 8 años. Peso máximo 110 kg.",
            condiciones_seguridad="Arnés certificado, casco y guía en cada plataforma.",
            politica_cancelacion="FLEXIBLE", estado="PUBLICADO")
        emp.actividades.set([act["Canopy"], act["Trekking"]])
        mods = []
        for orden, (metros, precio, minutos) in enumerate([(200, 12000, 30), (300, 18000, 45),
                                                          (500, 25000, 75)]):
            mods.append(Modalidad.objects.create(
                emprendimiento=emp, nombre=f"Circuito {metros} m",
                descripcion=f"Recorrido de {metros} metros con {metros // 50} plataformas.",
                precio=precio, tipo_precio="POR_PERSONA", capacidad_minima=1,
                capacidad_maxima=10, duracion_minutos=minutos, hora_inicio=time(10, 0),
                orden=orden))
        equipo = ServicioAdicional.objects.create(
            emprendimiento=emp, nombre="Arriendo de equipo GoPro", precio=8000,
            tipo_cobro="POR_UNIDAD", cantidad_maxima=3)
        equipo.modalidades.set(mods[1:])  # solo circuitos de 300 y 500 m
        self._foto(emp, "Canopy sobre el bosque de Antuco", portada=True)
        return emp

    def _emprendimiento_camping(self, act):
        emp_user = self._emprendedor("camping@demo.biotour.cl", "Pedro Sandoval",
                                     "Pedro Sandoval", "+56944444444")
        emp = Emprendimiento.objects.create(
            emprendedor=emp_user, nombre="Camping Ribera del Biobío",
            descripcion="Sitios de camping a orillas del río Biobío, con baños y quinchos.",
            tipo="ALOJAMIENTO", categoria="CAMPING", comuna="SANTA_BARBARA",
            sector="Ribera norte", direccion_exacta="Camino Santa Bárbara–Quilaco km 3",
            politica_cancelacion="ESTRICTA", estado="PUBLICADO")
        emp.actividades.set([act["Pesca"], act["Kayak"], act["Río y playa"]])
        for n in (1, 2, 3):
            Modalidad.objects.create(
                emprendimiento=emp, nombre=f"Sitio de camping N°{n}",
                descripcion="Sitio para carpa con mesa y punto de luz.", precio=12000,
                tipo_precio="POR_PERSONA_NOCHE", capacidad_minima=1, capacidad_maxima=6,
                orden=n)
        self._foto(emp, "Camping a orillas del río Biobío", portada=True)
        return emp  # sin evaluaciones: "Nuevo en BioTour"

    # --- Reservas y evaluaciones ------------------------------------------------
    def _reserva(self, viajero, modalidad, desde, noches, personas, estado, adicionales=(),
                 **extra):
        emp = modalidad.emprendimiento
        inicio = self.hoy + timedelta(days=desde)
        fin = inicio + timedelta(days=noches if emp.tipo == "ALOJAMIENTO" else 0)
        cot = calcular_total(modalidad, inicio, fin, personas, adicionales)
        reserva = Reserva.objects.create(
            viajero=viajero, modalidad=modalidad, fecha_inicio=inicio, fecha_fin=fin,
            cantidad_personas=personas, precio_unitario=modalidad.precio,
            tipo_precio=modalidad.tipo_precio, politica_cancelacion=emp.politica_cancelacion,
            hora_inicio_servicio=(emp.hora_ingreso if emp.tipo == "ALOJAMIENTO"
                                  else modalidad.hora_inicio or time(9, 0)),
            subtotal_modalidad=cot.subtotal_modalidad, total_adicionales=cot.total_adicionales,
            total_estimado=cot.total_estimado, estado=estado, **extra)
        for linea in cot.lineas_adicionales:
            ReservaAdicional.objects.create(
                reserva=reserva, adicional=linea["adicional"], cantidad=linea["cantidad"],
                precio_unitario=linea["precio_unitario"], tipo_cobro=linea["tipo_cobro"],
                subtotal=linea["subtotal"])
        if estado == "ACEPTADA":
            dias = max((fin - inicio).days, 1)
            for i in range(dias):
                Disponibilidad.objects.create(modalidad=modalidad,
                                              fecha=inicio + timedelta(days=i),
                                              estado="RESERVADA", reserva=reserva,
                                              origen="RESERVA")
        return reserva

    def _reservas_y_evaluaciones(self, cabanas, canopy, camping, alex, camila):
        ahora = timezone.now()
        c2, c4 = cabanas.modalidades.all()[:2]
        tinaja = cabanas.adicionales.get(nombre="Tinaja caliente")
        desayuno = cabanas.adicionales.get(nombre="Desayuno campestre")
        circ200, circ300 = canopy.modalidades.all()[:2]
        gopro = canopy.adicionales.get()
        sitio1 = camping.modalidades.first()

        # Futuras, en cada estado.
        self._reserva(alex, c4, 15, 2, 4, "PENDIENTE", [(tinaja, 1)],
                      mensaje_viajero="Llegamos cerca de las 18:00.")
        self._reserva(camila, c4, 16, 2, 3, "PENDIENTE")  # se cruza con la anterior (CP-03)
        self._reserva(alex, c2, 30, 2, 2, "ACEPTADA", [(tinaja, 1), (desayuno, 1)],
                      respondida_en=ahora, pago_recibido=True, pago_recibido_en=ahora)
        self._reserva(camila, circ300, 10, 0, 2, "ACEPTADA", [(gopro, 1)], respondida_en=ahora)
        self._reserva(alex, sitio1, 20, 3, 2, "RECHAZADA", respondida_en=ahora,
                      motivo_rechazo="Ese fin de semana el camping está cerrado por mantención.")
        self._reserva(camila, c2, 40, 1, 2, "CANCELADA_VIAJERO", cancelada_en=ahora,
                      estado_reembolso="NO_APLICA")
        self._reserva(alex, circ200, 5, 0, 3, "CANCELADA_PRESTADOR", cancelada_en=ahora,
                      motivo_cancelacion="Alerta meteorológica por viento.",
                      porcentaje_devolucion=100, estado_reembolso="PENDIENTE")

        # Finalizadas (pasadas) con evaluaciones.
        evaluaciones = [
            (alex, c4, -20, 2, 4, 5, "PUBLICADA", "Hermoso lugar, la tinaja fue lo mejor.",
             "¡Gracias por visitarnos, Alex!"),
            (camila, c2, -40, 1, 2, 4, "PUBLICADA", "Muy limpio y tranquilo.", ""),
            (alex, c2, -60, 2, 2, 5, "PUBLICADA", "", ""),
            (camila, c4, -8, 1, 3, 3, "PENDIENTE", "Bien, aunque el camino estaba difícil.", ""),
            (alex, circ300, -15, 0, 2, 5, "PUBLICADA", "Adrenalina pura y guías muy atentos.", ""),
            (camila, circ200, -25, 0, 2, 4, "PUBLICADA", "Corto pero entretenido.", ""),
        ]
        for viajero, mod, desde, noches, pers, nota, estado, texto, respuesta in evaluaciones:
            r = self._reserva(viajero, mod, desde, noches, pers, "ACEPTADA",
                              respondida_en=ahora, pago_recibido=True, pago_recibido_en=ahora)
            Evaluacion.objects.create(
                reserva=r, emprendimiento=mod.emprendimiento, viajero=viajero,
                calificacion_general=nota, atencion=nota, limpieza=max(nota - 1, 1),
                cumplimiento=nota, comentario=texto, estado_moderacion=estado,
                moderada_en=ahora if estado == "PUBLICADA" else None,
                respuesta_prestador=respuesta,
                respuesta_estado="PUBLICADA" if respuesta else "")
        # Finalizada sin evaluar (para probar "Evaluar experiencia").
        self._reserva(camila, c4, -3, 1, 2, "ACEPTADA", respondida_en=ahora)

        for emp in (cabanas, canopy, camping):
            recalcular_emprendimiento(emp)
