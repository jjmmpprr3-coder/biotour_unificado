"""El inicio sigue el prototipo aprobado: buscador, «¿Qué te mueve?», destinos, emprendimientos, eventos y afiliación."""
from django.test import TestCase
from django.urls import reverse

from apps.emprendimientos.forms import FiltroBusquedaForm


class InicioPrototipoTests(TestCase):

    def test_inicio_muestra_las_secciones_del_prototipo(self):
        r = self.client.get(reverse('portal:inicio'))
        for texto in ('¿Qué quieres hacer?', 'Cualquier presupuesto', '¿Qué te mueve?', 'Descubrir experiencias',
                      'Destinos de la provincia', 'Antuco', '¿Tienes un emprendimiento turístico?'):
            self.assertContains(r, texto)
        self.assertContains(r, 'action="/emprendimientos/descubrir/"')

    def test_buscador_acepta_presupuesto(self):
        form = FiltroBusquedaForm({'presupuesto': '50000'})
        self.assertTrue(form.is_valid())
        self.assertEqual(form.filtros()['presupuesto'], 50000)
        self.assertEqual(self.client.get('/emprendimientos/?presupuesto=50000').status_code, 200)
