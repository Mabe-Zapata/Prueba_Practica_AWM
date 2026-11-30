# CampusTareas · Examen práctico de Flutter y Docker

- **Nombre:** Maria Belen
- **Apellido:** Zapata Reyes
- **Variante:** Zapata · puerto 8081

## Levantar el backend

Desde la raíz del proyecto:

```bash
docker compose up -d --build
```

La API queda en `http://localhost:8081` (`/v1/tareas`).

## Ejecutar la app Flutter

Desde la carpeta `app/`:

```bash
flutter run -d chrome --web-port 5000 --dart-define=API_URL=http://localhost:8081
```

El puerto 5000 coincide con `CORS_ORIGIN` en `compose.yaml`, que permite a Chrome llamar a la API, por el error comentado con el emulador dentro del examen se realizaron todas las pruebas mediante el navegador de chrome

## Persistencia

Creé una tarea con `curl -X POST` (cuerpo JSON con `titulo`), ejecuté `docker compose down` y `docker compose up -d`, y al volver a consultar `/v1/tareas` la tarea seguía en la lista (evidencia en `evidencias/parte1.txt`).

Ademas a nivel de frontend se trabajo con persistencia bajando y volviendo a subir los contenedores al crear una nueva tarea, todo esto se encuentra en las capturas de pantalla dentro de evitencias.