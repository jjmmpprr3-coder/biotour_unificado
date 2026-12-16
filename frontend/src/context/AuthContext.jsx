import { useCallback, useEffect, useMemo, useState } from "react";
import { registrarSesionExpirada, renovarAccess } from "../services/api";
import * as authService from "../services/authService";
import { tokens } from "../services/tokens";
import { AuthContext } from "./authContexto";


export function AuthProvider({ children }) {
  const [usuario, setUsuario] = useState(null);
  const [cargando, setCargando] = useState(true);

  const guardarSesion = useCallback((datos) => {
    tokens.setAccess(datos.access);
    tokens.setRefresh(datos.refresh);
    setUsuario(datos.usuario);
    return datos.usuario;
  }, []);

  const cerrarSesion = useCallback(async () => {
    const refresh = tokens.getRefresh();
    try {
      if (refresh && tokens.getAccess()) await authService.logout(refresh);
    } catch {
      /* la sesión se cierra igual en el navegador */
    }
    tokens.limpiar();
    setUsuario(null);
    // Cierra también la sesión del portal (un solo inicio y cierre de sesión).
    try { await authService.cerrarSesionPortal(); } catch { /* sin sesión en el portal */ }
  }, []);

  // Al abrir la app: si hay refresh guardado, se recupera la sesión.
  useEffect(() => {
    registrarSesionExpirada(() => setUsuario(null));
    if (!tokens.getRefresh()) {
      // Si el usuario ya inició sesión en el portal, se usa esa misma sesión.
      authService.desdeSesionPortal()
        .then((datos) => { if (datos && datos.access) guardarSesion(datos); })
        .catch(() => {})
        .finally(() => setCargando(false));
      return;
    }
    renovarAccess()
      .then(() => authService.obtenerMe())
      .then(setUsuario)
      .catch(() => tokens.limpiar())
      .finally(() => setCargando(false));
  }, [guardarSesion]);

  const valor = useMemo(
    () => ({
      usuario,
      cargando,
      setUsuario,
      iniciarSesion: async (email, password) => guardarSesion(await authService.login(email, password)),
      guardarSesion,
      cerrarSesion,
    }),
    [usuario, cargando, guardarSesion, cerrarSesion],
  );

  return <AuthContext.Provider value={valor}>{children}</AuthContext.Provider>;
}
