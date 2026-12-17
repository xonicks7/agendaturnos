#!/usr/bin/env bash
# ============================================================
# Pruebas básicas (smoke tests) de AgendaTurnos
# Uso: bash tests/smoke-test.sh [URL_BASE]   (por defecto http://localhost:8080)
# Termina con código distinto de 0 si alguna comprobación falla.
# ============================================================
set -u
BASE="${1:-http://localhost:8080}"
FALLOS=0

ok()    { echo "  [OK]    $1"; }
falla() { echo "  [FALLA] $1"; FALLOS=$((FALLOS+1)); }

# Comprueba el código HTTP de una ruta
codigo() {
  local ruta="$1" esperado="$2"
  local real
  real=$(curl -s -o /dev/null -w "%{http_code}" "$BASE$ruta")
  if [ "$real" = "$esperado" ]; then ok "$ruta responde HTTP $real"; else falla "$ruta respondió HTTP $real (esperado $esperado)"; fi
}

# Comprueba que una ruta contenga un texto
contiene() {
  local ruta="$1" texto="$2"
  if curl -s "$BASE$ruta" | grep -q "$texto"; then ok "$ruta contiene '$texto'"; else falla "$ruta no contiene '$texto'"; fi
}

echo "== Smoke tests AgendaTurnos sobre $BASE =="
codigo   "/"                       200
contiene "/"                       "AgendaTurnos"
contiene "/"                       "Especialidades"
contiene "/"                       "Horarios disponibles"
contiene "/"                       "Solicitud de hora"
contiene "/"                       "Estado general del servicio"
codigo   "/verificacion.html"      200
contiene "/verificacion.html"      "ESTADO: OK"
codigo   "/css/styles.css"         200
codigo   "/js/app.js"              200
codigo   "/ruta-inexistente"       404
contiene "/ruta-inexistente"       "Página no encontrada"

echo "== Resultado: $FALLOS comprobación(es) fallida(s) =="
[ "$FALLOS" -eq 0 ]
