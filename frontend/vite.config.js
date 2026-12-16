import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

// En Docker el backend se llama "backend"; fuera de Docker es localhost.
const destino = process.env.VITE_PROXY_TARGET || "http://localhost:8000";

export default defineConfig({
  plugins: [react()],
  // Proyecto unificado: Django sirve la aplicación compilada desde static/app y la abre en /app/.
  base: "/static/app/",
  build: { outDir: "../static/app", emptyOutDir: true },
  server: {
    host: true,
    port: 5173,
    watch: { usePolling: true }, // necesario para detectar cambios con volúmenes de Docker en macOS
    proxy: {
      "/api": { target: destino, changeOrigin: true },
      "/media": { target: destino, changeOrigin: true },
      "/cuenta": { target: destino, changeOrigin: true },
    },
  },
});
