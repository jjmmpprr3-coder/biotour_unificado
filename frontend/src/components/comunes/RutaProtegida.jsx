import { Navigate, Outlet, useLocation } from "react-router";
import useAuth from "../../hooks/useAuth";
import Cargando from "./Cargando";

/** Protege rutas por rol. El backend valida igual (esto es solo navegación). */
export default function RutaProtegida({ roles }) {
  const { usuario, cargando } = useAuth();
  const location = useLocation();
  if (cargando) return <Cargando />;
  if (!usuario) return <Navigate to="/login" replace state={{ desde: location.pathname + location.search }} />;
  if (roles && !roles.includes(usuario.rol)) return <Navigate to="/403" replace />;
  if (usuario.rol === "VIAJERO" && usuario.requiere_aceptar_terminos) return <Navigate to="/aceptar-terminos" replace />;
  return <Outlet />;
}
