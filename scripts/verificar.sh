#!/usr/bin/env bash
# Verificación rápida del entorno. Ejecutar desde la raíz del proyecto:
#   ./scripts/verificar.sh

set -uo pipefail

WEB_PORT="${WEB_PORT:-8080}"

echo "== Versiones instaladas =="
docker --version || true
docker compose version || true
git --version || true

echo
echo "== Estado de los contenedores =="
docker compose ps || true

echo
echo "== Endpoint de salud de Nginx =="
curl -fsS "http://localhost:${WEB_PORT}/healthz" || echo "  [ERROR] Nginx no responde"

echo
echo "== Endpoint de salud de la API =="
curl -fsS "http://localhost:${WEB_PORT}/api/health" || echo "  [ERROR] La API no responde"

echo
echo
echo "== Estado de PostgreSQL desde la API =="
curl -fsS "http://localhost:${WEB_PORT}/api/db/status" || echo "  [ERROR] La base de datos no responde"

echo
echo
echo "== Muestra del sistema =="
curl -fsS "http://localhost:${WEB_PORT}/api/system" || echo "  [ERROR] No se pudo leer /api/system"

echo
echo
echo "== Códigos HTTP de los servicios web =="
for item in "Web:${WEB_PORT}/" "pgAdmin:5050/" "Jupyter:8888/"; do
  name="${item%%:*}"
  url="http://localhost:${item#*:}"
  code="$(curl -s -o /dev/null -w '%{http_code}' "$url" || true)"
  echo "  ${name}: ${code:-sin respuesta} (${url})"
done
