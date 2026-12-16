"""python manage.py probar_nube — comprueba la conexión con Backblaze B2 (sube, lee y borra un archivo de prueba).

Con --subir-media copia a la nube los archivos que estén en la carpeta media/ local (no borra los locales).
"""
from pathlib import Path

from django.conf import settings
from django.core.files.base import ContentFile
from django.core.files.storage import default_storage
from django.core.management.base import BaseCommand, CommandError
from django.utils import timezone


class Command(BaseCommand):
    help = 'Comprueba la conexión con Backblaze B2 y, si se pide, sube los archivos de media/.'

    def add_arguments(self, parser):
        parser.add_argument('--subir-media', action='store_true', help='Copia media/ local al bucket.')

    def handle(self, *args, **opciones):
        if not settings.USE_OBJECT_STORAGE:
            raise CommandError('USE_OBJECT_STORAGE=0: los archivos se guardan en la carpeta media/. '
                               'Pon USE_OBJECT_STORAGE=1 y las variables OBJECT_STORAGE_... en el .env.')
        bucket = settings.STORAGES['default']['OPTIONS']['bucket_name']
        self.stdout.write(f'Almacenamiento: {default_storage.__class__.__name__} · bucket {bucket}')
        nombre = default_storage.save(f'pruebas/conexion-{timezone.now():%Y%m%d%H%M%S}.txt',
                                      ContentFile(b'BioTour: prueba de conexion con Backblaze B2'))
        try:
            with default_storage.open(nombre) as archivo:
                ok = archivo.read().startswith(b'BioTour')
            self.stdout.write(f'  Subido y leído: {nombre} ({"correcto" if ok else "contenido distinto"})')
            self.stdout.write(f'  Enlace (firmado si el bucket es privado): {default_storage.url(nombre)[:90]}…')
        finally:
            default_storage.delete(nombre)
            self.stdout.write('  Archivo de prueba borrado.')
        if opciones['subir_media']:
            raiz = Path(settings.MEDIA_ROOT)
            total = 0
            for ruta in sorted(p for p in raiz.rglob('*') if p.is_file()):
                relativa = ruta.relative_to(raiz).as_posix()
                if not default_storage.exists(relativa):
                    with ruta.open('rb') as f:
                        default_storage.save(relativa, f)
                    total += 1
            self.stdout.write(f'  {total} archivo(s) de media/ copiados al bucket.')
        self.stdout.write(self.style.SUCCESS('Conexión con la nube correcta.'))
