# Plan paso a paso – Interfaz del Viajero y del Emprendedor (Unidad 3)

Basado en: Guía ABPro U3 (TIHV43), Rúbrica final, `INSTRUCCIONES_BIOTOUR.txt` v2 e
información de BioTour (08-12-2026). **Nuestro alcance:** interfaz del Viajero, interfaz del
Emprendedor y la base de datos que comparten con el menú principal y el administrador (otro
equipo).

## Regla para decidir qué va primero

1. **Primero lo que otros pasos necesitan** (datos → sesión → catálogo).
2. **Cada paso es una "rebanada vertical"**: base de datos + API + pantalla + prueba. No se
   avanza al siguiente sin cumplir su *criterio de terminado* (CT).
3. **Prioridad MoSCoW:** todo lo DEBE de viajero y emprendedor antes de cualquier DEBERÍA.
4. **El viajero no puede reservar si el emprendedor no configuró modalidades y calendario**,
   por eso los pasos se intercalan (viajero ve → emprendedor configura → viajero solicita →
   emprendedor responde).

## Vista general (orden de construcción)

| Paso | Qué | Interfaz | Prioridad | Rúbrica | Semana guía |
|---|---|---|---|---|---|
| 0 | Entorno local | – | ✅ hecho | 3.1.4.7 | 5 |
| 1 | **Base de datos + datos demo** | – | ✅ hecho | 3.1.2.3, 3.1.2.4 | 5 |
| 2 | Wireframes de pantallas principales (Figma) | ambas | DEBE | 3.1.1.1, 3.1.1.2 | 5 |
| 3 | Componentes base y guía de estilo | ambas | ✅ hecho | 3.1.1.2 | 5 |
| 4 | Registro, login, roles y T&C | ambas | ✅ hecho | 3.1.3.5 | 5-6 |
| 5 | Explorar + filtros | Viajero | ✅ hecho | 3.1.1.1 | 6 |
| 6 | Ficha del emprendimiento + total en vivo | Viajero | ✅ hecho | 3.1.1.1 | 6 |
| 7 | Espacio Emprendedor: ficha, modalidades, adicionales, política | Emprendedor | ✅ hecho | 3.1.1.1 | 6 |
| 8 | Calendario por modalidad (bloquear/habilitar) | Emprendedor | ✅ hecho | 3.1.1.1 | 6 |
| 9 | Solicitar reserva + Mis reservas | Viajero | ✅ hecho | 3.1.1.1, 3.1.3.5 | 6 |
| 10 | Bandeja de solicitudes: aceptar/rechazar + revelar datos | Emprendedor | ✅ hecho | 3.1.3.5 | 6 |
| 11 | Calendario en Google (enlace ICS) | Emprendedor | ✅ hecho | 3.1.1.1 | 6 |
| 12 | Evaluar experiencia + evaluaciones recibidas | ambas | ✅ hecho | 3.1.1.1 | 6-7 |
| 13 | Cancelaciones y reembolsos | ambas | ✅ hecho | 3.1.1.1 | 7 |
| 14 | Propuestas de cambio, Mi plan, campana | Emprendedor | ✅ hecho | 3.1.1.1 | 7 |
| 15 | Plan de pruebas y ejecución | ambas | DEBE | 3.1.5.9-11, 3.1.6.12-13 | 7 |
| 16 | Integración con el otro equipo + documentación | – | DEBE | 3.1.3.6, 3.1.4.8 | 7 |

---

## Paso 0 – Entorno local ✅

Repositorio `BIOTOUR/` (Django 5.2 + DRF, React 19 + Vite, MariaDB/MySQL).

```bash
cd BIOTOUR
./instalar_mac.sh     # solo la primera vez
./iniciar.sh          # http://localhost:5173 (React) – http://localhost:8000/api/docs/
```

CT: `http://localhost:8000/api/v1/salud/` responde `"ok": true` para MySQL.

## Paso 1 – Base de datos ✅

Hecho en la rama `fase-1-base-datos`. Detalle y contrato con el otro equipo en
[`docs/base_de_datos/README.md`](base_de_datos/README.md).

- 31 tablas MySQL en una sola base (usuario, perfil_emprendedor, emprendimiento, modalidad,
  servicio_adicional, foto, actividad, disponibilidad, reserva, reserva_adicional,
  evaluacion, plan, suscripcion, pago_suscripcion, calendario_ics, solicitud_cambio,
  notificacion, registro_actividad...).
- Reglas de negocio probadas: total con adicionales (CP-10), devolución por política
  (CP-24, CP-25), redondeo y permanencia (CP-30 a CP-32), UNIQUE de disponibilidad, cifrado
  de datos bancarios. `pytest` → 24 pruebas en verde, 94 % de cobertura.
- `python manage.py cargar_datos_demo`: 3 emprendimientos (cabañas 2/4/6/8 p + tinaja +
  desayuno; canopy 200/300/500 m + GoPro; camping "Nuevo en BioTour"), 2 viajeros, reservas
  en todos los estados y evaluaciones publicadas/pendientes.

## Paso 2 – Wireframes (Figma) de las pantallas principales

La guía pide **limitarse a las pantallas principales** (18 h). Dibujar en este orden:

**Viajero (6 pantallas):** 1) Explorar con filtros · 2) Ficha del emprendimiento ·
3) Solicitar reserva ("Un paso más cerca de tu viaje", pasos 01→04) · 4) Mis reservas ·
5) Detalle de reserva (datos revelados al aceptar) · 6) "¿Cómo fue tu experiencia?".

**Emprendedor (6 pantallas, menú lateral verde "Espacio Emprendedor"):**
1) Bienvenida del prestador (contraseña → T&C → Compromiso con la calidad) ·
2) Solicitudes (bandeja) · 3) Calendario por modalidad · 4) Mi emprendimiento (dos
secciones: "Se publica al guardar" / "Requiere aprobación de BioTour") ·
5) Modalidades y adicionales · 6) Evaluaciones recibidas.

Evaluar usabilidad (UX): máximo 1 acción principal por pantalla, botones ≥ 44 px, estado
siempre con **color + texto**. Exportar las imágenes a `docs/prototipo/` (se citan en el
informe como "Figura N").

## Paso 3 – Componentes base y guía de estilo

Construir una sola vez y reutilizar (consistencia = rúbrica 3.1.1.2):

| Carpeta | Componentes |
|---|---|
| `components/comunes/` | `Header` (logo, menú por rol, campana), `Footer`, `Boton`, `EstadoBadge`, `Cargando`, `MensajeVacio`, `Alerta`, `ModalConfirmacion`, `Paginacion`, `RutaProtegida` |
| `utils/` | `formatoCLP` ("$24.000"), `formatoFecha` ("12 → 13 dic 2026"), `estados` (texto y color por estado), `politicas` (tramos), `rangos` (Excelente...) |
| `styles/variables.css` | Ya existe: Verde Bosque `#4F6B4A`, Naranjo Amanecer `#F0862E`, Luz de amanecer `#FAFBDD`, Terracota `#6B3328`; Oswald (títulos) + Quicksand (cuerpo) |

CT: página de muestra con todos los componentes se ve bien en 360, 768 y 1366 px.

## Paso 4 – Registro, login, roles y T&C (común a ambas interfaces)

Sin sesión no hay viajero ni emprendedor; por eso va antes que cualquier pantalla privada.

1. API: `POST /auth/registro/`, `/auth/login/` (devuelve rol, `debe_cambiar_password`,
   `requiere_aceptar_terminos`, `requiere_compromiso_calidad`), `/auth/refresh/`,
   `/auth/logout/`, `/auth/me/`, `/auth/aceptar-terminos/`, `/auth/compromiso-calidad/`.
2. Front: `AuthContext` (access en memoria, refresh en localStorage), interceptor de Axios,
   `RutaProtegida rol="VIAJERO|EMPRENDEDOR"`.
3. Pantallas: `/login`, `/registro` (casillas obligatorias: mayor de 18, T&C viajeros,
   privacidad), `/bienvenida-prestador`, `/terminos/viajeros`, `/terminos/prestadores`.
4. Seguridad: throttling 5/min, mensajes genéricos, bloqueo revisado en cada petición.

CT: CP-02 (viajero en ruta de emprendedor → 403), CP-04 (bloqueado → rechazado con motivo),
CP-06 (primer ingreso del emprendedor), CP-23 (registro sin mayor de edad → 400).

## Paso 5 – Viajero: Explorar (`/explorar`)

1. API: `GET /catalogos/`, `GET /emprendimientos/` con filtros (comuna, categoría,
   actividad, precio, personas, fechas, accesible, calificación mínima, política, orden) y
   paginación de 12. Solo `estado = PUBLICADO` (usa los índices `emp_estado_*`).
2. Componentes: `Filtros` (en la URL), `TarjetaEmprendimiento` (foto, nombre, comuna ·
   sector, "Desde $12.000 por persona/noche", "★ 4,7 · Excelente · 3 evaluaciones" o
   **"Nuevo en BioTour"**).
3. Sin portada propia: `/` lleva al login (o al inicio del rol si hay sesión). Explorar y la
   ficha requieren sesión de viajero. La portada y el menú principal son del otro equipo.

CT: CP-01, CP-11, CP-31; búsqueda < 3 s.

## Paso 6 – Viajero: Ficha del emprendimiento (`/emprendimientos/:id`)

1. API: `GET /emprendimientos/{id}/` (sin dirección exacta, coordenadas ni contacto),
   `GET /modalidades/{id}/disponibilidad/`, `GET /reservas/cotizar/`.
2. Pantalla en este orden: galería → descripción y actividades → aviso "La ubicación exacta
   y los datos de contacto se comparten cuando el emprendedor confirma tu reserva" →
   **tarjetas de modalidades** → al elegir: calendario con días no disponibles, personas,
   `SelectorAdicionales`, `ResumenTotal` en vivo ("Total (impuestos incluidos)") →
   incluye/no incluye, normas → `PoliticaCancelacion` (barras verde 100 %, dorado 50 %, gris
   0 %) → `BloqueCalificacion` + reseñas.

CT: CP-10 (total 83.000), CP-21 (la ficha no expone datos privados); el viajero compara
modalidades y ve el total antes de solicitar.

## Paso 7 – Emprendedor: Espacio Emprendedor (ficha, modalidades, adicionales, política)

Va ahora porque las reservas del paso 9 necesitan modalidades y adicionales reales.

1. `LayoutEmprendedor` con menú lateral: Solicitudes · Calendario · Mi emprendimiento ·
   Modalidades · Adicionales · Evaluaciones · Mi plan.
2. `/emprendedor/emprendimiento`: sección "Se publica al guardar" (horarios, incluye, normas,
   `SelectorPolitica` con 3 tarjetas y aviso "El cambio aplica solo a reservas nuevas",
   pausar/publicar) y sección "Requiere aprobación de BioTour" (crea documento en
   `solicitudes_cambio`).
3. `/emprendedor/modalidades`: lista + `FormModalidad` (precio, tipo de precio, capacidad
   mín./máx., duración y hora para experiencias, activar/desactivar).
4. `/emprendedor/adicionales`: `FormAdicional` (precio, tipo de cobro, cantidad máxima,
   casillas de modalidades compatibles).
5. Permisos: solo sus propios emprendimientos (otro → 404).

CT: CP-05, CP-07, CP-12; `precio_desde` se actualiza al editar una modalidad.

## Paso 8 – Emprendedor: Calendario (`/emprendedor/calendario`)

Selector de modalidad + mes; grilla LUN–DOM con color **y** texto (crema libre, terracota
bloqueado, verde reservado). Selección múltiple → bloquear / habilitar. No se puede bloquear
un día reservado (409); advierte si hay solicitudes pendientes en esos días.

CT: CP-08.

## Paso 9 – Viajero: Solicitar reserva y Mis reservas

1. `/reservar/:modalidadId`: resumen, desglose, política resumida, 3 casillas obligatorias,
   avisos "Enviar una solicitud no garantiza la disponibilidad" y "No pagarás ahora".
   `POST /reservas/` (el backend recalcula el total y copia la política; ignora el total del
   front).
2. `/mis-reservas`: código, foto, fechas, total y `EstadoBadge` (Pendiente de respuesta,
   Aceptada, Rechazada + motivo, Cancelada por ti, Cancelada por el emprendedor,
   Finalizada). Botones según estado.
3. `/mis-reservas/:id`: detalle; si está ACEPTADA, dirección, mapa, contacto y datos
   bancarios con aviso "Verifica los datos antes de transferir".
4. Notificación `nueva_solicitud` al emprendedor (tabla `notificacion`).

CT: CP-03 (parte viajero), CP-09 (validaciones por campo), CP-22 (otro viajero → 404).

## Paso 10 – Emprendedor: Bandeja de solicitudes (`/emprendedor/solicitudes`)

Filtros por estado y modalidad; destacar > 48 h sin respuesta; panel "Revisa antes de
responder" con adicionales y total. **Aceptar** (transacción + `select_for_update`, crea
filas RESERVADA, rechaza automáticamente las cruzadas) / **Rechazar** (motivo obligatorio).
En aceptadas: "Marcar pago recibido".

CT: CP-03 completo; prueba de concurrencia: de dos aceptaciones simultáneas solo una queda
ACEPTADA (RNF-04).

## Paso 11 – Emprendedor: Google Calendar (`/emprendedor/calendario/google`)

Requisito "sumamente importante" para BioTour. Enlace ICS (`calendario_ics.token`) con botón
Copiar, instrucciones (Google Calendar → Otros calendarios → + → Desde URL), aviso de que
Google tarda algunas horas, botón "Generar nuevo enlace".

CT: CP-26; una reserva aceptada aparece en una cuenta real de Google Calendar.

## Paso 12 – Calificaciones

1. Viajero `/mis-reservas/:id/evaluar`: "¿Cómo fue tu experiencia?" → 5 estrellas
   obligatorias con etiqueta → 5 criterios opcionales → texto opcional → "Publicar
   evaluación" → mensaje "Será revisada por BioTour antes de publicarse".
2. Emprendedor `/emprendedor/evaluaciones`: promedio, rango, estado de permanencia
   explicado, responder, solicitar revisión.
3. La **moderación** la hace el panel de administrador (otro equipo): solo publicadas
   cuentan en el promedio.

CT: CP-27, CP-28, CP-29.

## Paso 13 – Cancelaciones y reembolsos (DEBERÍA)

Viajero: antes de cancelar muestra "Si cancelas ahora te corresponde X % de devolución
según la política <nombre>". Emprendedor: cancelar con motivo (100 % de devolución),
"Marcar reembolso realizado".

CT: CP-17, CP-24, CP-25.

## Paso 14 – Propuestas de cambio, Mi plan y campana (DEBERÍA)

`/emprendedor/cambios` (historial de `solicitudes_cambio`), `/emprendedor/plan` (plan,
vencimiento, pagos, "No renovar"), `Campana` de notificaciones para ambos roles.

## Paso 15 – Plan de pruebas (rúbrica 3.1.5 y 3.1.6 = 50 pts)

Planilla `docs/pruebas/plan_pruebas.xlsx` con: ID, HU/RF, precondición, pasos, datos,
**resultado esperado, resultado obtenido, estado, discrepancia, causa, recomendación**.
Incluir CP-01 a CP-31 que tocan viajero/emprendedor, pruebas de borde (fechas pasadas,
capacidad, 30 días para evaluar), una de integración (flujo completo solicitar → aceptar →
ver datos → evaluar), una de estrés (Locust, 50 usuarios) y usabilidad con 5 usuarios.

## Paso 16 – Integración y documentación

Entregar al otro equipo `docs/base_de_datos/README.md` (contrato), la API en `/api/docs/` y
acordar qué panel de administrador se usa (sección 14.6). Documentar la implementación paso
a paso en el README (rúbrica 3.1.4.8, 10 pts) y registrar en Git quién hizo cada parte con
pull requests revisados (rúbrica 3.1.3.6, 10 pts).

---

## Checklist de "terminado" por pantalla

- [ ] Cumple su HU y su caso de prueba.
- [ ] Estados de carga, vacío y error.
- [ ] Se ve bien en 360, 768 y 1366 px.
- [ ] Permisos por rol y por objeto; no expone datos privados antes de aceptar.
- [ ] Textos en español de Chile, montos "$24.000", promedios "4,7".
- [ ] Revisada por otro integrante (pull request).
