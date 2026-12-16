"""Viajero sin cuenta que quiere reservar: crea su cuenta, confirma el correo, inicia sesión y vuelve a la ficha."""
import re

from django.core import mail
from django.test import TestCase, override_settings

from apps.cuentas.models import Usuario

DESTINO = '/app/emprendimientos/3'


@override_settings(SITIO_URL='http://testserver')
class VolverALaFichaTests(TestCase):

    def test_flujo_completo_vuelve_a_la_ficha(self):
        r = self.client.get(f'/cuenta/registro/?next={DESTINO}')
        self.assertContains(r, 'volverás a la ficha')
        r = self.client.post('/cuenta/registro/', {
            'nombre': 'Paula Viajera', 'email': 'paula@correo.cl', 'password1': 'Clave.Segura.2026',
            'password2': 'Clave.Segura.2026', 'idioma_preferido': 'es', 'acepta_terminos': 'on', 'next': DESTINO})
        self.assertEqual(r.status_code, 200, r.content[:300])
        self.assertEqual(len(mail.outbox), 1)
        enlace = re.search(r'http://testserver(\S+)', mail.outbox[0].body).group(1)
        self.assertIn('next=%2Fapp%2Femprendimientos%2F3', enlace)
        r = self.client.get(enlace)
        self.assertContains(r, '/cuenta/ingresar/?next=/app/emprendimientos/3')
        self.assertTrue(Usuario.objects.get(email='paula@correo.cl').correo_verificado)
        r = self.client.post('/cuenta/ingresar/', {'username': 'paula@correo.cl', 'password': 'Clave.Segura.2026',
                                                   'next': DESTINO})
        self.assertRedirects(r, DESTINO, fetch_redirect_response=False)

    def test_next_externo_se_ignora(self):
        r = self.client.get('/cuenta/registro/?next=https://sitio-malo.com/')
        self.assertNotContains(r, 'name="next" value="https://sitio-malo.com/"')
        self.assertNotContains(r, 'ingresar/?next=https')
