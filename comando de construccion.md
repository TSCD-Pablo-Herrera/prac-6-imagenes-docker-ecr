# Comando de construcción

Desde la carpeta que contiene `app/` (con `Dockerfile`, `requirements.txt` y `webservice.py`):

```bash
docker build -t mi-flask-app:v1.0.0 app
```

Para la evidencia del informe se añadió `--no-cache`, que fuerza a ejecutar todas las etapas.

En este repositorio los tres ficheros están en la raíz, así que el comando equivalente es:

```bash
docker build -t mi-flask-app:v1.0.0 .
```

Prueba local antes de publicar:

```bash
docker run -d --name t1 -p 5000:5000 mi-flask-app:v1.0.0
curl http://localhost:5000
```

Respuesta: `Hola mundo!`
