# ============================================================
# AgendaTurnos - Imagen del portal web estático servido con Nginx
# ============================================================
# Imagen base oficial, liviana (Alpine) y con versión fijada
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="AgendaTurnos" \
      org.opencontainers.image.description="Portal web de información y solicitud de horas médicas (simulado)" \
      org.opencontainers.image.version="1.0.0"

# Configuración propia de Nginx (página 404 personalizada y cabeceras)
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Contenido estático del portal
COPY site/ /usr/share/nginx/html/

# Puerto interno del contenedor (se publica como 8080 en compose.yaml)
EXPOSE 80

# Healthcheck: el contenedor se considera sano si responde la ruta de verificación
HEALTHCHECK --interval=15s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/verificacion.html || exit 1
