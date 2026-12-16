import { useEffect } from "react";
import { useLocation, useSearchParams } from "react-router";
import Cargando from "../../components/comunes/Cargando";

/**
 * BioTour tiene UNA sola pantalla de inicio de sesión (la del portal, /cuenta/ingresar/).
 * Esta ruta lleva allí y le pide volver a la página de la aplicación que la persona quería ver.
 */
export default function IngresoPortal() {
  const location = useLocation();
  const [params] = useSearchParams();
  useEffect(() => {
    const desde = location.state?.desde || params.get("siguiente") || "";
    const seguro = desde.startsWith("/") && !desde.startsWith("//") ? desde : "";
    const volver = seguro ? `?next=${encodeURIComponent(`/app${seguro}`)}` : "";
    window.location.replace(`/cuenta/ingresar/${volver}`);
  }, [location.state, params]);
  return <main className="container py-5"><Cargando /></main>;
}
