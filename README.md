# BioTour · Proyecto unificado

Plataforma de turismo rural y de naturaleza de la Provincia del Biobío. Este proyecto une en **un solo sistema Django** los dos módulos del curso, siguiendo la *Guía de Integración* del profesor (`docs_integracion/`):

| Módulo | Qué hace | Tecnología |
|---|---|---|
| **Portal Público y Gestión** (Grupo 4) | Portal público, búsqueda y fichas, «Quiero descubrir», afiliación de emprendedores, membresías, reseñas por revisar, baja calificación, contenido, estadísticas, idiomas ES/EN/PT y **panel del administrador** | Django con plantillas |
| **Reservas** (grupo Reservas) | Reservas del viajero, Espacio Emprendedor (solicitudes, calendario, modalidades, evaluaciones, plan), notificaciones, calendario .ics | API REST (DRF + JWT) + aplicación **React** |

Ambos módulos comparten **una base de datos** (`biotour`), **una tabla de usuarios** y **un almacenamiento de archivos** (carpeta `media/` o Backblaze B2). No se eliminó ninguna funcionalidad de ninguno de los dos.

---

## Puesta en marcha rápida (Windows, 5 pasos)

**Requisitos:** Python 3.12 o 3.13, MariaDB **10.11** (en XAMPP quedó en el puerto **3307**) y phpMyAdmin. Node.js **no** es necesario: la aplicación React ya va compilada en `static/app/`.

1. **Base de datos.** En phpMyAdmin (servidor MariaDB 10.11, `http://localhost/phpmyadmin/index.php?server=2`) → pestaña **Importar** → elegir `datos/biotour_unificado.sql` → **Continuar**. Se crea la base `biotour` con todas las tablas y datos.
2. **Instalar.** Doble clic en `instalar.bat` (crea el entorno virtual, instala `requirements.txt` y copia `.env.example` a `.env`).
3. **Configurar `.env`.** Completar como mínimo `DB_PORT=3307`, `DB_PASSWORD` (la contraseña de root de MariaDB 10.11), `DJANGO_SECRET_KEY` y `FERNET_KEY` (ver «Archivo .env»).
4. **Iniciar.** Doble clic en `iniciar.bat`.
5. **Abrir** <http://127.0.0.1:8000>.

Lo mismo a mano, desde la terminal de VS Code:

```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
copy .env.example .env
python manage.py migrate          # no cambia nada si importaste el SQL; deja la base al día
python manage.py runserver
```

### Empezar con la base vacía (alternativa al SQL)

1. En phpMyAdmin crear la base vacía `biotour` con cotejamiento `utf8mb4_unicode_ci`.
2. Ejecutar:

```bash
python manage.py migrate                       # tablas, disparadores y catálogos (comunas, categorías, planes)
python manage.py loaddata datos/datos_portal.json   # datos del portal (opcional)
python manage.py cargar_datos_demo             # cuentas y reservas demo de Reservas (usa DEMO_PASSWORD)
python manage.py vincular_portal               # une cada emprendimiento de Reservas con su ficha del portal
python manage.py createsuperuser               # administrador propio (opcional)
```

---

## Direcciones principales

| Dirección | Para quién | Qué es |
|---|---|---|
| `/` | Todos | Portal público (inicio, explorar, quiero descubrir, afíliate) |
| `/cuenta/ingresar/` | Todos | Inicio de sesión del portal (un solo inicio de sesión para todo BioTour) |
| `/panel/` | Administrador | Panel BioTour: solicitudes, emprendimientos, **membresías e ingresos**, **cambios desde Reservas**, reseñas, baja calificación, contenido, estadísticas |
| `/membresias/panel/` | Administrador | Ingresos por membresías con filtros por día, semana, mes, rango y **exportación a Excel** |
| `/app/` | Viajero / Emprendedor | Aplicación de Reservas (React) |
| `/app/mis-reservas` | Viajero | Gestionar reservas, evaluar la experiencia |
| `/app/emprendedor` | Emprendedor | Espacio Emprendedor |
| `/api/v1/` | Sistemas externos | API del portal (token Bearer `RESERVAS_API_TOKEN`) |
| `/api/reservas/v1/` | Aplicación React | API del módulo de Reservas (JWT) |
| `/api/docs/` | Desarrolladores | Documentación interactiva de la API de Reservas (Swagger) |
| `/admin-django/` | Soporte técnico | Administración técnica de Django |

## Cuentas incluidas en `biotour_unificado.sql`

Las contraseñas **no** se escriben en este documento.

| Correo | Rol | Origen | Contraseña |
|---|---|---|---|
| `admin@biotour.cl` | Administrador | Portal | La misma de la base del portal |
| `viajero1@correo.cl`, `camila.viajera@correo.cl` | Viajero | Portal | La misma de la base del portal |
| `emprendedor1@correo.cl`, `emprendedor3@correo.cl`, `emprendedor4@correo.cl` | Emprendedor | Portal | La misma de la base del portal |
| `admin@demo.biotour.cl` | Administrador | Reservas (demo) | Valor de `DEMO_PASSWORD` con que se generó el SQL (lo entrega el equipo) |
| `alex@demo.biotour.cl`, `camila@demo.biotour.cl` | Viajero | Reservas (demo) | Igual que arriba |
| `cabanas@demo.biotour.cl`, `canopy@demo.biotour.cl`, `camping@demo.biotour.cl` | Emprendedor | Reservas (demo) | Igual que arriba |

Para poner **tu propia** contraseña a las cuentas demo: escribe `DEMO_PASSWORD` en el `.env` y ejecuta `python manage.py cargar_datos_demo --borrar` (vuelve a crear los datos demo y su ficha en el portal). Para cambiar la de una cuenta: `python manage.py changepassword correo@dominio.cl`.

---

## Archivo .env

El `.env` guarda las claves de cada equipo. **Nunca se sube a GitHub ni se entrega.** Partir de `.env.example`.

| Grupo | Variables | Qué poner |
|---|---|---|
| Django | `DJANGO_SECRET_KEY`, `DJANGO_DEBUG`, `DJANGO_ALLOWED_HOSTS`, `DJANGO_CSRF_TRUSTED_ORIGINS`, `DJANGO_SSL_REDIRECT` | Clave secreta; `1` desarrollo / `0` producción; hosts permitidos; orígenes HTTPS de confianza; `1` para redirigir a HTTPS |
| Base de datos | `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_HOST`, `DB_PORT` | `biotour`, `root`, tu contraseña, `127.0.0.1`, `3307` |
| Reservas | `FERNET_KEY`, `DEMO_PASSWORD`, `BIOTOUR_WHATSAPP` | Clave de cifrado de datos bancarios; contraseña de las cuentas demo; WhatsApp de BioTour |
| Nube | `USE_OBJECT_STORAGE`, `OBJECT_STORAGE_...` | `0` carpeta `media/`; `1` Backblaze B2 (ver abajo) |
| Correo | `EMAIL_...` | Por defecto los correos se muestran en la terminal |
| Membresías | `PASARELA_PAGO`, `MERCADOPAGO_ACCESS_TOKEN`, `SITIO_URL` | `SIMULADA` o `MERCADO_PAGO` (modo prueba) |
| API del portal | `RESERVAS_API_TOKEN` | Token para sistemas externos |

Generar claves:

```bash
python -c "import secrets; print(secrets.token_urlsafe(50))"                                   # DJANGO_SECRET_KEY y RESERVAS_API_TOKEN
python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())"     # FERNET_KEY
```

> Los datos bancarios de las cuentas demo del SQL se cifraron con otra `FERNET_KEY`; con la tuya se ven vacíos (no es un error). `cargar_datos_demo --borrar` los vuelve a cifrar con tu clave.

---

## Conexión a la nube: Backblaze B2

Todo el proyecto guarda sus archivos con el **mismo almacenamiento** de Django (`django-storages`, compatible con S3): fotos y videos de las fichas, documentos de formalización, imágenes del portal, fotos del catálogo de Reservas y fotos que proponen los emprendedores.

1. En Backblaze → **Buckets** → *Create a Bucket*: nombre (ej. `biotour-media`), **Private**.
2. En **Application Keys** → *Add a New Application Key* con acceso de lectura y escritura a ese bucket. Guardar *keyID* y *applicationKey* (se muestran una sola vez).
3. En el `.env`:

```ini
USE_OBJECT_STORAGE=1
OBJECT_STORAGE_BUCKET=biotour-media
OBJECT_STORAGE_ENDPOINT=https://s3.<region>.backblazeb2.com      # el «Endpoint» que muestra el bucket
OBJECT_STORAGE_REGION=<region>                                      # ej. us-east-005
OBJECT_STORAGE_ACCESS_KEY=<keyID>
OBJECT_STORAGE_SECRET_KEY=<applicationKey>
OBJECT_STORAGE_PRIVADO=1                                            # enlaces firmados que vencen en 1 hora
```

4. Comprobar la conexión y, si ya tenías archivos en `media/`, subirlos:

```bash
python manage.py probar_nube
python manage.py probar_nube --subir-media
```

Con `USE_OBJECT_STORAGE=0` todo se guarda en la carpeta `media/` del PC (desarrollo).

---

## Cómo se unieron los dos módulos

| Punto de unión | Cómo funciona |
|---|---|
| **Usuarios** | Una sola tabla `usuario` (modelo `cuentas.Usuario`, contraseñas Argon2). Se agregaron los campos que usa Reservas (teléfono, términos, último acceso, etc.). Roles: `ADMINISTRADOR`, `EMPRENDEDOR`, `VIAJERO`. |
| **Inicio de sesión único** | Quien inicia sesión en el portal entra directo a `/app/` (la aplicación pide sus tokens JWT con `POST /api/reservas/v1/auth/desde-sesion/`). Cerrar sesión en cualquiera de los dos cierra ambos. |
| **Emprendimientos** | La ficha pública (`emprendimiento`, portal) y la oferta reservable (`res_emprendimiento`, Reservas) quedan unidas 1:1 por `res_emprendimiento.id_emprendimiento_portal`. Al aprobar un emprendimiento **FORMAL** en el panel se crea su oferta de Reservas en borrador; al crear una oferta en Reservas se crea su ficha en el portal. Nombre, descripción y publicación se mantienen iguales. El botón «Ver disponibilidad y reservar» de la ficha abre la reserva en `/app/`. |
| **Reseñas** | El viajero evalúa en Reservas → la reseña llega **pendiente** a *Panel → Reseñas por revisar* → al publicarla o rechazarla, la decisión vuelve a Reservas y se recalculan los promedios de ambos lados. |
| **Propuestas de cambio** | Lo que el emprendedor propone en su Espacio (información pública, fotos, datos bancarios, plan) se revisa en *Panel → Cambios desde Reservas*. Los datos bancarios **nunca** se muestran al administrador. |
| **Membresías** | El panel muestra juntos los pagos en línea del portal (`pago_membresia`) y los pagos de plan registrados en Reservas (`pago_suscripcion`), con una columna «Origen». |
| **Archivos** | Un solo almacenamiento (carpeta `media/` o Backblaze B2). |
| **Diseño** | El portal adopta la paleta y tipografías del módulo de Reservas (verde oliva, crema, amarillo sol; Oswald y Quicksand) en `static/css/tema-unificado.css`. Solo cambian colores y letras. |

Tablas renombradas de Reservas para no chocar con las del portal: `res_emprendimiento`, `res_plan`, `res_suscripcion`.

## Panel de membresías: filtros y Excel

En *Panel BioTour → Membresías e ingresos → Pagos de membresías*:

- **Período:** este mes, un día, una semana (lunes a domingo), un mes, entre fechas, este año o todo.
- **Estado:** aprobados, pendientes, rechazados o todos. **Origen:** portal, Reservas o ambos. **Búsqueda** por nombre del emprendimiento.
- Totales del período (total aprobado, cantidad, promedio y por plan).
- **Exportar a Excel** descarga el mismo filtro en `BioTour_membresias_<período>.xlsx`:
  - Hoja **Pagos**: título, filtro aplicado, fecha de generación, encabezados fijos con autofiltro, montos en pesos y totales.
  - Hoja **Resumen**: totales por plan y por mes.

Solo se muestran ingresos de BioTour: nunca reservas, ventas ni cuentas bancarias de los emprendedores.

---

## Estructura

```
apps/
  cuentas, portal, catalogos, afiliacion, emprendimientos, membresias,      ← Portal Público y Gestión
  panel, calidad, contenido, estadisticas, avisos, api
  usuarios, catalogo, reservas, emprendedor, calificaciones,                 ← Reservas
  suscripciones, integraciones, comun
  integracion                                                               ← unión de ambos (vínculo, reseñas, cambios, sesión única)
config/            settings.py, urls.py, settings_test.py
frontend/          código fuente React (Vite)  →  se compila a static/app/
templates/         plantillas del portal y del panel
static/            estilos, imágenes, fuentes y la app React compilada
datos/             biotour_unificado.sql y datos_portal.json
docs_integracion/  guía del profesor, matriz original y matriz COMPLETADA (CSV y Excel)
docs_reservas/     documentación original del módulo de Reservas
```

## Modificar la aplicación React (opcional)

Requiere Node.js 20 o superior.

```bash
cd frontend
npm install
npm run dev        # desarrollo en http://localhost:5173 (usa el Django de http://localhost:8000)
npm run build      # compila a static/app/ (lo que sirve Django en /app/)
npm test           # pruebas de la interfaz
```

## Pruebas

```bash
pip install -r requirements-dev.txt
pytest
```

Corre en conjunto las pruebas del portal, las de Reservas, las del reporte de membresías y las de la integración (277 pruebas). Se necesita que el usuario de MariaDB pueda crear la base `test_biotour`.

## Modo producción

1. En el `.env`: `DJANGO_DEBUG=0`, `DJANGO_ALLOWED_HOSTS` con el dominio, `DJANGO_CSRF_TRUSTED_ORIGINS=https://tu-dominio` y `USE_OBJECT_STORAGE=1`. Para probar en el PC sin HTTPS: `DJANGO_SSL_REDIRECT=0`.
2. `python manage.py collectstatic --noinput`
3. `waitress-serve --listen=127.0.0.1:8000 config.wsgi:application`

## Problemas frecuentes

| Mensaje | Solución |
|---|---|
| `Can't connect to MySQL server` | MariaDB 10.11 no está encendido o `DB_PORT` no es `3307`. |
| `MariaDB 10.5 or later is required` | Se está usando el MySQL 10.4 de XAMPP: usar MariaDB 10.11 (`DB_PORT=3307`). |
| `Access denied for user 'root'` | Revisar `DB_PASSWORD`. |
| `Falta FERNET_KEY en el .env` | Generar la clave (ver «Archivo .env»). |
| `/app/` dice «La aplicación de Reservas aún no está compilada» | Ejecutar `npm run build` en `frontend/`. |
| Imágenes del portal que no aparecen | Copiar la carpeta `media/` del proyecto anterior del portal a la raíz de este proyecto (o subirla a B2 con `probar_nube --subir-media`). |
| `No module named ...` | Activar el entorno (`venv\Scripts\activate`) e instalar `requirements.txt`. |
