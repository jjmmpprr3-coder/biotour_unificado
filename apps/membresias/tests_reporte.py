"""Pruebas del reporte de membresías: filtros por día, semana, mes y rango, y exportación a Excel."""
from datetime import datetime, time, timedelta
from io import BytesIO

from django.test import TestCase
from django.urls import reverse
from django.utils import timezone
from openpyxl import load_workbook

from apps.cuentas.models import Usuario
from apps.panel.servicios import aprobar_solicitud
from apps.panel.tests import crear_solicitud
from apps.suscripciones.models import PagoSuscripcion, Plan as PlanReservas, Suscripcion as SuscripcionReservas

from . import reporte
from .models import EstadoPago, PagoMembresia


def momento(dia):
    return timezone.make_aware(datetime.combine(dia, time(10, 30)))


class ReporteMembresiasTests(TestCase):

    def setUp(self):
        self.admin = Usuario.objects.create_superuser('admin@biotour.cl', 'Admin', 'Antuco2026')
        self.e = aprobar_solicitud(crear_solicitud(), self.admin, 'INFORMAL')
        self.hoy = timezone.localdate()
        s = self.e.suscripcion
        self.lunes = self.hoy - timedelta(days=self.hoy.weekday())
        datos = [(self.hoy, 24990, EstadoPago.APROBADO), (self.hoy - timedelta(days=40), 24990, EstadoPago.APROBADO),
                 (self.hoy, 24990, EstadoPago.RECHAZADO)]
        for i, (dia, monto, estado) in enumerate(datos):
            PagoMembresia.objects.create(suscripcion=s, plan=s.plan, tipo='RENOVACION', periodo=dia.replace(day=1),
                                         monto=monto, pasarela='SIMULADA', estado=estado, fecha_pago=momento(dia),
                                         id_transaccion_pasarela=f'T{i}')
        emp = Usuario.objects.create_user('emp@biotour.cl', 'Rosa Reservas', 'Clave.Segura.2026', rol='EMPRENDEDOR')
        plan = PlanReservas.objects.create(nombre='Plan Reservas', precio_mensual=30000)
        sus = SuscripcionReservas.objects.create(emprendedor=emp, plan=plan, precio_acordado=30000,
                                                 fecha_activacion=self.hoy, dia_renovacion=1,
                                                 proximo_vencimiento=self.hoy + timedelta(days=30))
        PagoSuscripcion.objects.create(suscripcion=sus, periodo_desde=self.hoy, periodo_hasta=self.hoy + timedelta(days=29),
                                       monto=30000, fecha_pago=self.hoy, registrado_por=self.admin)
        self.client.force_login(self.admin)

    def test_filtro_por_dia_junta_portal_y_reservas(self):
        filtro = reporte.leer_filtro({'periodo': 'dia', 'dia': self.hoy.isoformat()})
        filas = reporte.filas(filtro)
        self.assertEqual(sorted(f.monto for f in filas), [24990, 30000])
        self.assertEqual(reporte.resumen(filas)['total_aprobado'], 54990)

    def test_filtro_por_semana_mes_y_rango(self):
        semana = f'{self.hoy.isocalendar()[0]}-W{self.hoy.isocalendar()[1]:02d}'
        self.assertEqual(len(reporte.filas(reporte.leer_filtro({'periodo': 'semana', 'semana': semana}))), 2)
        antes = self.hoy - timedelta(days=40)
        mes = reporte.leer_filtro({'periodo': 'mes_elegido', 'mes': antes.strftime('%Y-%m')})
        self.assertEqual([f.monto for f in reporte.filas(mes)], [24990])
        rango = reporte.leer_filtro({'periodo': 'rango', 'desde': antes.isoformat(), 'hasta': self.hoy.isoformat()})
        self.assertEqual(len(reporte.filas(rango)), 3)

    def test_filtros_de_estado_y_origen(self):
        todos = reporte.leer_filtro({'periodo': 'todo', 'estado': ''})
        self.assertEqual(len(reporte.filas(todos)), 4)
        rechazados = reporte.leer_filtro({'periodo': 'todo', 'estado': 'RECHAZADO'})
        self.assertEqual([f.estado for f in reporte.filas(rechazados)], ['Rechazado'])
        solo_reservas = reporte.leer_filtro({'periodo': 'todo', 'origen': 'RESERVAS'})
        self.assertEqual([f.monto for f in reporte.filas(solo_reservas)], [30000])

    def test_valores_invalidos_vuelven_a_este_mes(self):
        filtro = reporte.leer_filtro({'periodo': 'xx', 'estado': 'zz', 'origen': 'yy'})
        self.assertEqual((filtro.periodo, filtro.estado, filtro.origen), ('mes', 'APROBADO', ''))
        self.assertEqual(filtro.desde, self.hoy.replace(day=1))

    def test_panel_muestra_filtros_y_boton_excel(self):
        r = self.client.get(reverse('membresias:panel'), {'periodo': 'dia', 'dia': self.hoy.isoformat()})
        self.assertContains(r, 'Exportar a Excel')
        self.assertContains(r, '$54.990')

    def test_exporta_excel_ordenado_con_totales(self):
        r = self.client.get(reverse('membresias:exportar_excel'), {'periodo': 'todo'})
        self.assertEqual(r.status_code, 200)
        self.assertIn('BioTour_membresias_historial.xlsx', r['Content-Disposition'])
        libro = load_workbook(BytesIO(r.content))
        self.assertEqual(libro.sheetnames, ['Pagos', 'Resumen'])
        hoja = libro['Pagos']
        self.assertEqual(hoja['A5'].value, 'Fecha')
        self.assertEqual(hoja['I5'].value, 'Monto (CLP)')
        montos = [hoja.cell(row=f, column=9).value for f in range(6, 9)]
        self.assertEqual(sorted(montos), [24990, 24990, 30000])
        self.assertEqual(hoja.auto_filter.ref, 'A5:J8')

    def test_solo_el_administrador_puede_exportar(self):
        self.client.logout()
        r = self.client.get(reverse('membresias:exportar_excel'))
        self.assertNotEqual(r.status_code, 200)
