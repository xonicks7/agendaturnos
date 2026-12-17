# AgendaTurnos

Portal web de información y solicitud de horas médicas para una red de centros de atención ambulatoria.
Aplicación web **estática** servida con **Nginx** en **Docker**, con pipeline CI/CD en **GitHub Actions**
y despliegue **simulado** en un entorno de desarrollo local. Proyecto académico (DevOps, IACC).

## Funcionalidad
- Especialidades médicas.
- Horarios disponibles **simulados** (filtrables por especialidad).
- Formulario de solicitud de hora **no funcional** (demostrativo, no envía datos).
- Estado general del servicio.
- Ruta de verificación: `/verificacion.html` (responde `ESTADO: OK`).
- Página 404 personalizada para rutas inexistentes.

## Estructura
```
.github/workflows/ci-cd.yml   Pipeline CI/CD (build -> test -> deploy)
Dockerfile                    Imagen nginx:1.27-alpine con el sitio y healthcheck
compose.yaml                  Servicio "web" (contenedor agendaturnos-web) en el puerto 8080
nginx/default.conf            Configuración de Nginx (404 personalizada, cabeceras)
site/                         index.html, verificacion.html, 404.html, css/, js/
tests/smoke-test.sh           Pruebas básicas de contenido y rutas
evidencias/                   Capturas para el informe
```

## Requisitos
Git, Docker Desktop (con Docker Compose) y un navegador.

## Ejecución local
```bash
docker compose up -d --build        # construye y levanta el servicio
docker compose ps                   # estado (debe decir "healthy")
curl http://localhost:8080/verificacion.html
bash tests/smoke-test.sh            # pruebas básicas (Git Bash / Linux / macOS)
docker logs agendaturnos-web        # logs de acceso de Nginx
docker stats --no-stream agendaturnos-web   # métricas puntuales
docker compose down                 # detiene y elimina el contenedor
```
Abrir en el navegador: http://localhost:8080 y http://localhost:8080/verificacion.html

## Pipeline CI/CD
| Evento | build | test | deploy |
|---|---|---|---|
| Pull request hacia `main` | Sí | Sí | Omitido |
| Push a `main` | Sí | Sí | Sí (simulado) |

- **build**: verifica archivos, valida `compose.yaml`, construye la imagen y valida `nginx -t`.
- **test** (`needs: build`): levanta la imagen y ejecuta `tests/smoke-test.sh`.
- **deploy** (`needs: test`, solo push a `main`): `docker compose up -d`, espera `healthy`,
  `docker compose ps`, consulta `verificacion.html`, logs/stats y `docker compose down`.

## Seguridad
El repositorio no contiene credenciales, tokens ni datos personales. Los datos de horarios son ficticios.
