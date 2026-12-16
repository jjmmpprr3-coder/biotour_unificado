import api from "./api";

export const login = (email, password) => api.post("/auth/login/", { email, password }).then((r) => r.data);
export const logout = (refresh) => api.post("/auth/logout/", { refresh });
export const obtenerMe = () => api.get("/auth/me/").then((r) => r.data);
export const actualizarMe = (datos) => api.patch("/auth/me/", datos).then((r) => r.data);
export const cambiarPassword = (datos) => api.post("/auth/cambiar-password/", datos).then((r) => r.data);
export const aceptarTerminos = (tipo, version) =>
  api.post("/auth/aceptar-terminos/", { tipo, version }).then((r) => r.data);
export const aceptarCompromisoCalidad = () =>
  api.post("/auth/compromiso-calidad/", { acepta: true }).then((r) => r.data);

// ---- Un solo inicio de sesión para todo BioTour ----
function csrfToken() {
  const meta = typeof document !== "undefined" && document.querySelector('meta[name="csrf-token"]');
  return meta ? meta.getAttribute("content") : "";
}

/** Si el usuario ya inició sesión en el portal, entrega sus tokens JWT; si no, null. */
export const desdeSesionPortal = () =>
  api
    .post("/auth/desde-sesion/", {}, { headers: { "X-CSRFToken": csrfToken() } })
    .then((r) => r.data)
    .catch(() => null);

/** Cierra la sesión del portal (cookie de Django). */
export const cerrarSesionPortal = () =>
  api.post("/auth/cerrar-sesion-portal/", {}, { headers: { "X-CSRFToken": csrfToken() } });
