"""Reporte de ingresos por membresías: filtros por día, semana, mes o rango y exportación a Excel.

Junta los dos orígenes de pagos del proyecto unificado:
- Portal: pagos de membresía en línea (tabla pago_membresia).
- Reservas: pagos de plan que el administrador registra a mano (tabla pago_suscripcion).

Solo muestra ingresos de BioTour. Nunca muestra reservas, ventas ni cuentas bancarias de los emprendedores.
"""
from dataclasses import dataclass
from datetime import date, datetime, time, timedelta
from io import BytesIO

from django.utils import timezone

from apps.suscripciones.models import PagoSuscripcion

from .models import EstadoPago, PagoMembresia

PERIODOS = [
    ('mes', 'Este mes'), ('dia', 'Un día'), ('semana', 'Una semana'), ('mes_elegido', 'Un mes'),
    ('rango', 'Entre fechas'), ('anio', 'Este año'), ('todo', 'Todo'),
]
ESTADOS = [('APROBADO', 'Aprobados'), ('PENDIENTE', 'Pendientes'), ('RECHAZADO', 'Rechazados'), ('', 'Todos')]
ORIGENES = [('', 'Todos los pagos'), ('PORTAL', 'Pagos en línea'),
            ('RESERVAS', 'Pagos registrados por BioTour')]
MESES = ['enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto', 'septiembre',
         'octubre', 'noviembre', 'diciembre']


@dataclass
class Fila:
    fecha: datetime
    origen: str
    emprendimiento: str
    plan: str
    tipo: str
    periodo: str
    medio: str
    estado: str
    monto: int
    referencia: str


@dataclass
class Filtro:
    periodo: str
    desde: date | None
    hasta: date | None
    estado: str
    origen: str
    texto: str
    valores: dict

    @property
    def descripcion(self):
        if self.desde is None:
            rango = 'Todo el historial'
        elif self.desde == self.hasta:
            rango = self.desde.strftime('%d-%m-%Y')
        else:
            rango = f"{self.desde.strftime('%d-%m-%Y')} al {self.hasta.strftime('%d-%m-%Y')}"
        estado = dict(ESTADOS).get(self.estado, 'Todos')
        origen = dict(ORIGENES).get(self.origen, 'Todos los pagos')
        extra = f' · Búsqueda: «{self.texto}»' if self.texto else ''
        return f'{rango} · {estado} · {origen}{extra}'


def _fecha(valor):
    try:
        return date.fromisoformat(valor)
    except (TypeError, ValueError):
        return None


def leer_filtro(datos):
    """Interpreta los parámetros GET. Cualquier valor inválido vuelve a «Este mes»."""
    hoy = timezone.localdate()
    periodo = datos.get('periodo') or 'mes'
    desde = hasta = None
    if periodo == 'dia':
        desde = hasta = _fecha(datos.get('dia')) or hoy
    elif periodo == 'semana':
        # <input type="week"> entrega «2026-W51»; la semana va de lunes a domingo.
        try:
            anio, semana = (datos.get('semana') or '').split('-W')
            desde = date.fromisocalendar(int(anio), int(semana), 1)
        except (ValueError, TypeError):
            desde = hoy - timedelta(days=hoy.weekday())
        hasta = desde + timedelta(days=6)
    elif periodo == 'mes_elegido':
        try:
            anio, mes = (int(x) for x in (datos.get('mes') or '').split('-'))
            desde = date(anio, mes, 1)
        except (ValueError, TypeError):
            desde = hoy.replace(day=1)
        hasta = (desde.replace(day=28) + timedelta(days=4)).replace(day=1) - timedelta(days=1)
    elif periodo == 'rango':
        desde, hasta = _fecha(datos.get('desde')), _fecha(datos.get('hasta'))
        desde = desde or hasta or hoy.replace(day=1)
        hasta = hasta or hoy
        if hasta < desde:
            desde, hasta = hasta, desde
    elif periodo == 'anio':
        desde, hasta = hoy.replace(month=1, day=1), hoy.replace(month=12, day=31)
    elif periodo == 'todo':
        pass
    else:
        periodo = 'mes'
        desde = hoy.replace(day=1)
        hasta = (desde.replace(day=28) + timedelta(days=4)).replace(day=1) - timedelta(days=1)
    estado = datos.get('estado', 'APROBADO')
    estado = estado if estado in dict(ESTADOS) else 'APROBADO'
    origen = datos.get('origen', '')
    origen = origen if origen in dict(ORIGENES) else ''
    texto = (datos.get('q') or '').strip()[:60]
    valores = {
        'periodo': periodo, 'estado': estado, 'origen': origen, 'q': texto,
        'dia': (desde or hoy).isoformat() if periodo == 'dia' else datos.get('dia', hoy.isoformat()),
        'semana': (f'{desde.isocalendar()[0]}-W{desde.isocalendar()[1]:02d}' if periodo == 'semana'
                   else datos.get('semana', f'{hoy.isocalendar()[0]}-W{hoy.isocalendar()[1]:02d}')),
        'mes': desde.strftime('%Y-%m') if periodo == 'mes_elegido' else datos.get('mes', hoy.strftime('%Y-%m')),
        'desde': desde.isoformat() if periodo == 'rango' else datos.get('desde', ''),
        'hasta': hasta.isoformat() if periodo == 'rango' else datos.get('hasta', ''),
    }
    return Filtro(periodo, desde, hasta, estado, origen, texto, valores)


def _limites(filtro):
    """Desde/hasta como fecha y hora (MariaDB sin tablas de zonas horarias no filtra bien con __date)."""
    inicio = timezone.make_aware(datetime.combine(filtro.desde, time.min))
    fin = timezone.make_aware(datetime.combine(filtro.hasta + timedelta(days=1), time.min))
    return inicio, fin


def filas(filtro):
    """Pagos de ambos orígenes, del más reciente al más antiguo."""
    resultado = []
    if filtro.origen in ('', 'PORTAL'):
        pagos = PagoMembresia.objects.select_related('suscripcion__emprendimiento', 'plan')
        if filtro.desde:
            inicio, fin = _limites(filtro)
            pagos = pagos.filter(fecha_pago__gte=inicio, fecha_pago__lt=fin)
        if filtro.estado:
            pagos = pagos.filter(estado=filtro.estado)
        if filtro.texto:
            pagos = pagos.filter(suscripcion__emprendimiento__nombre__icontains=filtro.texto)
        for p in pagos:
            resultado.append(Fila(
                fecha=timezone.localtime(p.fecha_pago), origen='En línea',
                emprendimiento=p.suscripcion.emprendimiento.nombre, plan=str(p.plan),
                tipo=p.get_tipo_display(), periodo=f'{MESES[p.periodo.month - 1]} {p.periodo.year}',
                medio='Mercado Pago' if p.pasarela == 'MERCADO_PAGO' else p.pasarela.title(),
                estado=p.get_estado_display(), monto=p.monto,
                referencia=f'MEM-{p.pk}'))
    # Los pagos registrados en Reservas siempre están confirmados (el administrador los ingresa al recibirlos).
    if filtro.origen in ('', 'RESERVAS') and filtro.estado in ('', EstadoPago.APROBADO):
        pagos = PagoSuscripcion.objects.select_related('suscripcion__plan', 'suscripcion__emprendedor')
        if filtro.desde:
            pagos = pagos.filter(fecha_pago__gte=filtro.desde, fecha_pago__lte=filtro.hasta)
        if filtro.texto:
            pagos = pagos.filter(suscripcion__emprendedor__nombre__icontains=filtro.texto)
        for p in pagos:
            emp = p.suscripcion.emprendedor
            ofertas = list(emp.emprendimientos_reserva.values_list('nombre', flat=True)[:2])
            resultado.append(Fila(
                fecha=timezone.make_aware(datetime.combine(p.fecha_pago, time(12, 0))), origen='Registrado por BioTour',
                emprendimiento=' / '.join(ofertas) or emp.nombre, plan=p.suscripcion.plan.nombre,
                tipo='Mensualidad', periodo=f"{p.periodo_desde.strftime('%d-%m-%Y')} al {p.periodo_hasta.strftime('%d-%m-%Y')}",
                medio=p.medio.capitalize(), estado='Aprobado', monto=p.monto, referencia=f'SUS-{p.pk}'))
    resultado.sort(key=lambda f: f.fecha, reverse=True)
    return resultado


def resumen(lista):
    aprobadas = [f for f in lista if f.estado == 'Aprobado']
    por_plan = {}
    for f in aprobadas:
        cantidad, total = por_plan.get(f.plan, (0, 0))
        por_plan[f.plan] = (cantidad + 1, total + f.monto)
    return {
        'cantidad': len(lista),
        'total_aprobado': sum(f.monto for f in aprobadas),
        'cantidad_aprobada': len(aprobadas),
        'promedio': round(sum(f.monto for f in aprobadas) / len(aprobadas)) if aprobadas else 0,
        'por_plan': sorted(por_plan.items(), key=lambda x: -x[1][1]),
    }


def excel(filtro, lista):
    """Libro Excel con dos hojas: «Pagos» (detalle) y «Resumen» (totales por plan y por mes)."""
    from openpyxl import Workbook
    from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
    from openpyxl.utils import get_column_letter

    verde, crema = '1F3B2D', 'F3F1E7'
    titulo_f = Font(bold=True, size=14, color=verde)
    cab_f = Font(bold=True, color='FFFFFF')
    cab_fill = PatternFill('solid', fgColor=verde)
    total_fill = PatternFill('solid', fgColor=crema)
    borde = Border(bottom=Side(style='thin', color='D9D9D9'))
    clp = '"$"#,##0'

    libro = Workbook()
    hoja = libro.active
    hoja.title = 'Pagos'
    hoja['A1'] = 'BioTour · Ingresos por membresías'
    hoja['A1'].font = titulo_f
    hoja['A2'] = f'Filtro: {filtro.descripcion}'
    hoja['A3'] = f"Generado: {timezone.localtime().strftime('%d-%m-%Y %H:%M')}"
    hoja['A2'].font = hoja['A3'].font = Font(italic=True, color='555555')
    columnas = ['Fecha', 'Origen', 'Emprendimiento', 'Plan', 'Tipo de pago', 'Período pagado', 'Medio',
                'Estado', 'Monto (CLP)', 'Referencia']
    anchos = [17, 22, 34, 22, 18, 26, 16, 12, 15, 13]
    fila_cab = 5
    for col, (nombre, ancho) in enumerate(zip(columnas, anchos), start=1):
        celda = hoja.cell(row=fila_cab, column=col, value=nombre)
        celda.font, celda.fill = cab_f, cab_fill
        celda.alignment = Alignment(horizontal='center', vertical='center', wrap_text=True)
        hoja.column_dimensions[get_column_letter(col)].width = ancho
    hoja.row_dimensions[fila_cab].height = 22
    r = fila_cab
    for f in lista:
        r += 1
        valores = [f.fecha.replace(tzinfo=None), f.origen, f.emprendimiento, f.plan, f.tipo, f.periodo,
                   f.medio, f.estado, f.monto, f.referencia]
        for col, valor in enumerate(valores, start=1):
            celda = hoja.cell(row=r, column=col, value=valor)
            celda.border = borde
        hoja.cell(row=r, column=1).number_format = 'dd-mm-yyyy hh:mm'
        hoja.cell(row=r, column=1).alignment = Alignment(horizontal='left')
        hoja.cell(row=r, column=9).number_format = clp
    if lista:
        hoja.auto_filter.ref = f'A{fila_cab}:J{r}'
    hoja.freeze_panes = f'A{fila_cab + 1}'
    # Impresión: horizontal y ajustada al ancho de una hoja.
    for h in (hoja,):
        h.page_setup.orientation = 'landscape'
        h.page_setup.fitToWidth, h.page_setup.fitToHeight = 1, 0
        h.sheet_properties.pageSetUpPr.fitToPage = True
        h.print_title_rows = f'{fila_cab}:{fila_cab}'
    r += 2
    datos = resumen(lista)
    for etiqueta, valor, formato in [
        ('Total aprobado', datos['total_aprobado'], clp),
        ('Pagos aprobados', datos['cantidad_aprobada'], '0'),
        ('Pagos en el reporte', datos['cantidad'], '0'),
        ('Pago promedio (aprobados)', datos['promedio'], clp),
    ]:
        hoja.merge_cells(start_row=r, start_column=6, end_row=r, end_column=8)
        rotulo = hoja.cell(row=r, column=6, value=etiqueta)
        rotulo.font, rotulo.alignment = Font(bold=True), Alignment(horizontal='right')
        celda = hoja.cell(row=r, column=9, value=valor)
        celda.number_format, celda.font = formato, Font(bold=True)
        for col in (6, 7, 8, 9):
            hoja.cell(row=r, column=col).fill = total_fill
        r += 1

    # Hoja 2: resumen por plan y por mes (solo pagos aprobados).
    res = libro.create_sheet('Resumen')
    res['A1'] = 'Resumen de pagos aprobados'
    res['A1'].font = titulo_f
    res['A2'] = f'Filtro: {filtro.descripcion}'
    res['A2'].font = Font(italic=True, color='555555')

    def tabla(fila, titulo, encabezados, registros):
        res.cell(row=fila, column=1, value=titulo).font = Font(bold=True, size=12, color=verde)
        fila += 1
        for col, nombre in enumerate(encabezados, start=1):
            celda = res.cell(row=fila, column=col, value=nombre)
            celda.font, celda.fill = cab_f, cab_fill
        inicio = fila + 1
        for registro in registros:
            fila += 1
            for col, valor in enumerate(registro, start=1):
                res.cell(row=fila, column=col, value=valor).border = borde
            res.cell(row=fila, column=3).number_format = clp
        fila += 1
        res.cell(row=fila, column=1, value='Total').font = Font(bold=True)
        if registros:
            res.cell(row=fila, column=2, value=f'=SUM(B{inicio}:B{fila - 1})')
            res.cell(row=fila, column=3, value=f'=SUM(C{inicio}:C{fila - 1})')
        else:
            res.cell(row=fila, column=2, value=0)
            res.cell(row=fila, column=3, value=0)
        res.cell(row=fila, column=3).number_format = clp
        for col in (1, 2, 3):
            res.cell(row=fila, column=col).fill = total_fill
            res.cell(row=fila, column=col).font = Font(bold=True)
        return fila + 2

    fila = tabla(4, 'Por plan', ['Plan', 'Pagos', 'Monto (CLP)'],
                 [(plan, c, t) for plan, (c, t) in datos['por_plan']])
    por_mes = {}
    for f in lista:
        if f.estado == 'Aprobado':
            clave = (f.fecha.year, f.fecha.month)
            c, t = por_mes.get(clave, (0, 0))
            por_mes[clave] = (c + 1, t + f.monto)
    tabla(fila, 'Por mes', ['Mes', 'Pagos', 'Monto (CLP)'],
          [(f'{MESES[m - 1].capitalize()} {a}', c, t) for (a, m), (c, t) in sorted(por_mes.items())])
    for col, ancho in zip('ABC', (30, 12, 18)):
        res.column_dimensions[col].width = ancho

    salida = BytesIO()
    libro.save(salida)
    return salida.getvalue()


def nombre_archivo(filtro):
    if filtro.desde is None:
        sufijo = 'historial'
    elif filtro.desde == filtro.hasta:
        sufijo = filtro.desde.isoformat()
    else:
        sufijo = f'{filtro.desde.isoformat()}_a_{filtro.hasta.isoformat()}'
    return f'BioTour_membresias_{sufijo}.xlsx'
