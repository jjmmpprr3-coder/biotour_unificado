# Base de datos BioTour – modelo y contrato de integración

Rúbrica: **3.1.2.3** (estructura: relaciones, índices, modelos por tipo de dato) y
**3.1.2.4** (normalización y optimización). Fuente de verdad: `backend/apps/*/models.py`
(las migraciones de Django crean todo). Este documento es el **contrato con el equipo que
desarrolla el menú principal y el panel de administrador** (INSTRUCCIONES, sección 14).

| Archivo | Para qué |
|---|---|
| `biotour_mysql.sql` | Esquema completo (31 tablas) para quien no use Django. Generado desde las migraciones. |
| `biotour_datos_iniciales.sql` | Planes y actividades iniciales. |
| `biotour_completa_con_demo.sql` | Base completa (esquema + datos de prueba: 6 cuentas, 3 emprendimientos, 10 modalidades, 14 reservas en todos los estados, 6 evaluaciones). Se importa sin Django. |
| `backend/apps/catalogo/management/commands/cargar_datos_demo.py` | Datos de demostración. |

## 1. Una sola base relacional

Todo vive en **MySQL 8.4 / MariaDB** (`biotour`). La guía (3.1.2) pide *elegir* entre
relacional y no relacional; elegimos relacional porque los datos centrales (reservas, pagos,
disponibilidad) necesitan integridad referencial, transacciones (evitar reservas solapadas)
y montos exactos. Los pocos datos de forma variable (lo que propone cada solicitud de cambio,
el detalle de la bitácora) se guardan en columnas `JSON` de MySQL, así que no hace falta un
segundo motor: un solo respaldo, una sola conexión y llaves foráneas reales en todas partes.

## 2. Diagrama entidad-relación (MySQL)

```mermaid
erDiagram
    usuario ||--o| perfil_emprendedor : "tiene (EMPRENDEDOR)"
    usuario ||--o{ emprendimiento : "administra"
    emprendimiento ||--o{ modalidad : "ofrece"
    emprendimiento ||--o{ servicio_adicional : "ofrece"
    servicio_adicional }o--o{ modalidad : "adicional_modalidad"
    emprendimiento }o--o{ actividad : "emprendimiento_actividad"
    emprendimiento ||--o{ foto : "muestra"
    modalidad |o--o{ foto : "muestra"
    modalidad ||--o{ disponibilidad : "dia ocupado/bloqueado"
    usuario ||--o{ reserva : "solicita (VIAJERO)"
    modalidad ||--o{ reserva : "se reserva"
    reserva ||--o{ reserva_adicional : "incluye"
    servicio_adicional ||--o{ reserva_adicional : ""
    reserva |o--o{ disponibilidad : "ocupa"
    reserva ||--o| evaluacion : "se evalua"
    emprendimiento ||--o{ evaluacion : "recibe"
    usuario ||--o{ suscripcion : "contrata"
    plan ||--o{ suscripcion : ""
    suscripcion ||--o{ pago_suscripcion : "registra"
    emprendimiento ||--o| calendario_ics : "exporta a Google"
    usuario ||--o{ solicitud_cambio : "propone (EMPRENDEDOR)"
    emprendimiento ||--o{ solicitud_cambio : "afecta"
    usuario ||--o{ notificacion : "recibe"
    usuario |o--o{ registro_actividad : "realiza"
```

## 3. Tablas (resumen)

| Tabla | Clave / restricciones importantes | Índices |
|---|---|---|
| `usuario` (**compartida**) | `email` único (login), `rol` VIAJERO/EMPRENDEDOR/ADMIN, bloqueo con motivo, versión de T&C aceptada | `rol` |
| `perfil_emprendedor` | 1-1 con usuario; **datos bancarios cifrados (Fernet)** | `usuario_id` único |
| `emprendimiento` | ficha comercial única; datos privados (dirección, coordenadas) separados; `precio_desde`, `calificacion_promedio`, `cantidad_evaluaciones` cacheados | (estado, comuna), (estado, categoría), (estado, calificación), `precio_desde` |
| `modalidad` | `precio > 0`, `capacidad_minima ≤ capacidad_maxima` (CHECK) | (emprendimiento, activo), `precio` |
| `servicio_adicional` + `adicional_modalidad` | compatibilidad N-M con modalidades | único (adicional, modalidad) |
| `disponibilidad` | **UNIQUE (modalidad, fecha)**: última barrera contra reservas solapadas. Día sin fila = libre | único (modalidad, fecha) |
| `reserva` | `codigo` único BT-AAAA-NNN; copia de precio, política y hora; CHECK fechas, personas ≥ 1, devolución ∈ {0,50,100} | (modalidad, estado), (viajero, creada_en), (estado, fecha_inicio) |
| `reserva_adicional` | copia de precio y tipo de cobro | único (reserva, adicional) |
| `evaluacion` | 1 por reserva (único), general 1..5 (CHECK), moderación | (emprendimiento, estado), (estado, creada_en) |
| `plan`, `suscripcion`, `pago_suscripcion` | día de renovación 1..31 (CHECK) | `estado`, `proximo_vencimiento` |
| `calendario_ics` | token secreto único (enlace para Google Calendar) | `token` único |
| `solicitud_cambio` | `tipo` y `estado` controlados; `datos_nuevos`/`datos_actuales` en JSON (los bancarios **cifrados**) | (estado, creado_en), (emprendedor, tipo, estado) |
| `notificacion` | `destinatario_id` **o** `destinatario_rol = 'ADMIN'` (CHECK) | (destinatario, leida, creado_en), (destinatario_rol, leida, creado_en) |
| `registro_actividad` | solo se agregan filas; **sin datos personales ni bancarios** en `detalle` | (accion, fecha), (entidad, entidad_id) |

**Normalización (3FN)**: cada hecho se guarda una vez (comunas y categorías como listas
controladas, actividades en tabla propia, compatibilidad en tabla puente). Las únicas
redundancias son **deliberadas y documentadas**:

- *Copias en la reserva* (precio, política, hora): exigencia legal de los T&C – un cambio
  posterior del prestador no afecta reservas ya hechas.
- *Cachés* en `emprendimiento` (`precio_desde`, promedio, cantidad): el catálogo filtra y
  ordena sin calcular agregados en cada búsqueda (RNF-05: ≤ 3 s con 50 usuarios). Se
  recalculan por código (`Modalidad.save()` y `calificaciones.services.recalcular_emprendimiento`).

## 4. Tablas de flujo con el panel de administrador

| Tabla | Campos clave | Quién escribe / quién lee |
|---|---|---|
| `solicitud_cambio` | `emprendedor_id`, `emprendimiento_id`, `modalidad_id`, `tipo` (`INFORMACION_PUBLICA`, `DATOS_BANCARIOS`, `FOTOGRAFIA`, `ELIMINAR_FOTOGRAFIA`, `CAMBIO_PLAN`), `datos_actuales`, `datos_nuevos`, `comentario_emprendedor`, `estado` (`PENDIENTE`/`APROBADA`/`RECHAZADA`), `comentario_admin`, `revisado_por_id`, `revisado_en` | Emprendedor crea → **Admin aprueba/rechaza** y aplica el cambio |
| `notificacion` | `destinatario_id` **o** `destinatario_rol`, `tipo`, `titulo`, `mensaje`, `enlace`, `datos`, `leida`, `creado_en` | Todos crean (vía `comun.notificaciones.notificar`); cada usuario lee las suyas; el admin además las de `destinatario_rol = 'ADMIN'` |
| `registro_actividad` | `usuario_id`, `rol`, `accion` ("reserva.aceptada"...), `entidad`, `entidad_id`, `detalle`, `ip`, `fecha` | Todos agregan; Admin lee |

## 5. Contrato con el equipo del menú principal y administrador

### 5.1 Cómo conectarse (recomendado → alternativo)

1. **Mismo repositorio y mismo proyecto Django (recomendado).** El otro equipo agrega sus
   vistas en `apps/administracion` (ya existe, sin modelos) y sus páginas en
   `frontend/src/pages/admin` y `pages/publico`. Importan los modelos:
   `from apps.catalogo.models import Emprendimiento`. Cero duplicación.
2. **Otro stack, misma base.** Se les crea un usuario propio con privilegios mínimos:
   ```sql
   CREATE USER 'biotour_admin'@'%' IDENTIFIED BY '<clave>';
   GRANT SELECT ON biotour.* TO 'biotour_admin'@'%';
   GRANT INSERT, UPDATE ON biotour.usuario TO 'biotour_admin'@'%';
   GRANT INSERT, UPDATE ON biotour.perfil_emprendedor TO 'biotour_admin'@'%';
   GRANT INSERT, UPDATE ON biotour.emprendimiento TO 'biotour_admin'@'%';
   GRANT UPDATE ON biotour.evaluacion TO 'biotour_admin'@'%';
   GRANT INSERT, UPDATE ON biotour.plan TO 'biotour_admin'@'%';
   GRANT INSERT, UPDATE ON biotour.suscripcion TO 'biotour_admin'@'%';
   GRANT INSERT ON biotour.pago_suscripcion TO 'biotour_admin'@'%';
   ```
   Restricción: **las contraseñas y los datos bancarios no se pueden escribir desde fuera
   de Django** (hash PBKDF2 de Django y cifrado Fernet). Para crear emprendedores o iniciar
   sesión deben usar la API (`POST /api/v1/auth/login/`, `/administracion/emprendedores/`).
3. **Solo API REST.** Documentada en `http://localhost:8000/api/docs/`.

### 5.2 Quién es dueño de cada dato (no escribir lo que no es propio)

| Dato | Escribe Viajero/Emprendedor (nosotros) | Escribe Admin / Menú (otro equipo) |
|---|---|---|
| `usuario` | registro de VIAJERO, aceptación de T&C, cambio de contraseña | crear EMPRENDEDOR (con `debe_cambiar_password = 1`), bloquear (`bloqueado`, `motivo_bloqueo`, `bloqueado_en`) |
| `emprendimiento` | horarios, incluye/no incluye, normas, `politica_cancelacion`, PUBLICADO ⇄ DESACTIVADO | crear, aprobar cambios de nombre/descripción/ubicación/fotos, suspender (`SUSPENDIDO_*`) |
| `modalidad`, `servicio_adicional`, `disponibilidad` | **sí** (edición directa, decisión D-01) | solo lectura (o corrección puntual) |
| `reserva`, `reserva_adicional` | **sí** (totales los calcula SIEMPRE el backend) | **solo lectura** |
| `evaluacion` | viajero crea; prestador responde / pide revisión | moderar: `estado_moderacion`, `motivo_moderacion`, `moderada_por`, `moderada_en`, `respuesta_estado` – y luego llamar a `recalcular_emprendimiento` |
| `plan`, `suscripcion`, `pago_suscripcion` | solo lectura (emprendedor ve su plan; "no renovar") | **sí** |
| `solicitud_cambio` | emprendedor crea | admin cambia `estado`, `comentario_admin`, `revisado_*` y aplica el cambio |
| `notificacion` | crear para `destinatario_rol: "ADMIN"` (p. ej. `permanencia_bajo_minimo`) | crear para viajeros/emprendedores; marcar `leida` |

### 5.3 Valores controlados (no inventar otros)

- `usuario.rol`: `VIAJERO`, `EMPRENDEDOR`, `ADMIN`.
- `emprendimiento.estado`: `BORRADOR`, `PUBLICADO`, `SUSPENDIDO_CALIFICACION`, `SUSPENDIDO_PAGO`, `DESACTIVADO`. **El menú principal muestra solo `PUBLICADO`.**
- `emprendimiento.comuna`: 33 claves (`SANTA_BARBARA`, `LOS_ANGELES`...) en `apps/comun/constantes.py`.
- `reserva.estado`: `PENDIENTE`, `ACEPTADA`, `RECHAZADA`, `CANCELADA_VIAJERO`, `CANCELADA_PRESTADOR`. "Finalizada" = ACEPTADA con `fecha_fin` < hoy (no se guarda).
- `evaluacion.estado_moderacion`: `PENDIENTE`, `PUBLICADA`, `RECHAZADA`.
- `solicitud_cambio.tipo` y `.estado`: ver sección 4.

### 5.4 Redirección después del login (sección 3.3)

`VIAJERO` → `/perfil` · `EMPRENDEDOR` → `/bienvenida-prestador` (primer ingreso) o
`/emprendedor` · `ADMIN` → `/administracion`.

### 5.5 Consulta que el menú principal puede usar para el catálogo

```sql
SELECT e.id, e.nombre, e.comuna, e.sector, e.categoria, e.precio_desde,
       e.calificacion_promedio, e.cantidad_evaluaciones,
       (SELECT f.imagen FROM foto f WHERE f.emprendimiento_id = e.id AND f.es_portada = 1
        LIMIT 1) AS portada
FROM emprendimiento e
WHERE e.estado = 'PUBLICADO'
ORDER BY e.calificacion_promedio DESC;
```
Nunca seleccionar `direccion_exacta`, `latitud`, `longitud`, `indicaciones_acceso` ni datos
de `perfil_emprendedor` en vistas públicas (T&C viajeros punto 5).

## 6. Recrear la base en local

```bash
cd backend && source .venv/bin/activate
python manage.py migrate                 # crea las 31 tablas
python manage.py cargar_datos_demo       # o --borrar para recargar
```

Cuentas demo (contraseña = `DEMO_PASSWORD` del `.env`): `admin@demo.biotour.cl`,
`cabanas@`, `canopy@`, `camping@demo.biotour.cl` (emprendedores), `alex@`,
`camila@demo.biotour.cl` (viajeros).
