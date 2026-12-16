"""Configuración para las pruebas automáticas (pytest). No usar en desarrollo ni en producción."""
from .settings import *  # noqa: F401,F403
from .settings import os

# Clave Fernet fija y pública, válida SOLO para pruebas: nunca usarla en un entorno real.
FERNET_KEY = os.getenv('FERNET_KEY_PRUEBAS', 'Y2xhdmUtc29sby1wYXJhLXBydWViYXMtYmlvdG91ciE=')
USE_OBJECT_STORAGE = False
STORAGES = {
    'default': {'BACKEND': 'django.core.files.storage.FileSystemStorage'},
    'staticfiles': {'BACKEND': 'django.contrib.staticfiles.storage.StaticFilesStorage'},
}
EMAIL_BACKEND = 'django.core.mail.backends.locmem.EmailBackend'
PASARELA_PAGO = 'SIMULADA'
