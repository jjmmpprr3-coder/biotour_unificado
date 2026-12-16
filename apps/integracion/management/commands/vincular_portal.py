"""python manage.py vincular_portal — crea la ficha del portal de cada emprendimiento de Reservas sin vincular."""
from django.core.management.base import BaseCommand

from apps.catalogo.models import Emprendimiento as Oferta
from apps.emprendimientos.models import Emprendimiento as Ficha
from apps.integracion.vinculo import asignar_intereses, crear_membresia, oferta_desde_ficha, vincular


class Command(BaseCommand):
    help = 'Vincula 1:1 las ofertas de Reservas con las fichas del portal (crea la que falte).'

    def handle(self, *args, **opciones):
        pendientes = Oferta.objects.filter(ficha_portal__isnull=True).select_related('emprendedor')
        total = 0
        for oferta in pendientes:
            ficha = vincular(oferta)
            total += 1
            self.stdout.write(f'  {oferta.nombre} → ficha del portal #{ficha.pk}')
        con_intereses = 0
        for oferta in Oferta.objects.filter(ficha_portal__isnull=False).select_related('ficha_portal'):
            if asignar_intereses(oferta.ficha_portal, oferta):
                con_intereses += 1
                self.stdout.write(f'  {oferta.ficha_portal.nombre}: intereses asignados')
            if crear_membresia(oferta.ficha_portal, oferta):
                self.stdout.write(f'  {oferta.ficha_portal.nombre}: membresía del portal creada')
        creadas = 0
        for ficha in Ficha.objects.filter(tipo_formalizacion='FORMAL', oferta_reservas__isnull=True):
            oferta = oferta_desde_ficha(ficha)
            if oferta:
                creadas += 1
                self.stdout.write(f'  {ficha.nombre} → oferta de Reservas #{oferta.pk} (borrador)')
        self.stdout.write(self.style.SUCCESS(
            f'Listo: {total} ficha(s) creada(s) en el portal, {creadas} oferta(s) creada(s) en Reservas '
            f'y {con_intereses} ficha(s) con intereses asignados.'))
