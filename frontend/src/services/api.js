import axios from "axios";
import { tokens } from "./tokens";

// Rutas de la API de reservas de BioTour.
export const API_BASE = "/api/reservas/v1";
const api = axios.create({ baseURL: API_BASE, timeout: 10000 });

api.interceptors.request.use((config) => {
  const access = tokens.getAccess();
  if (access) config.headers.Authorization = `Bearer ${access}`;
  return config;
});

let renovando = null;
let alExpirarSesion = () => {};
export function registrarSesionExpirada(fn) {
  alExpirarSesion = fn;
}

async function pedirAccess() {
  const refresh = tokens.getRefresh();
  if (!refresh) throw new Error("sin refresh");
  const { data } = await axios.post(`${API_BASE}/auth/refresh/`, { refresh });
  tokens.setAccess(data.access);
  if (data.refresh) tokens.setRefresh(data.refresh);
  return data.access;
}

/**
 * Renueva el access UNA sola vez aunque lo pidan varias partes a la vez: el refresh rota
 * (cada uno sirve una vez), así que dos renovaciones paralelas harían fallar la segunda y
 * cerrarían la sesión recién recuperada.
 */
export function renovarAccess() {
  if (!renovando) renovando = pedirAccess().finally(() => { renovando = null; });
  return renovando;
}

// Si el access expiró (15 min), se renueva una vez con el refresh y se repite la petición.
api.interceptors.response.use(
  (r) => r,
  async (error) => {
    const original = error.config;
    const esAuth = original?.url?.startsWith("/auth/login") || original?.url?.startsWith("/auth/refresh");
    if (error.response?.status === 401 && !original._reintento && !esAuth && tokens.getRefresh()) {
      original._reintento = true;
      try {
        await renovarAccess();
        return api(original);
      } catch {
        tokens.limpiar();
        alExpirarSesion();
      }
    }
    return Promise.reject(error);
  },
);

export default api;
