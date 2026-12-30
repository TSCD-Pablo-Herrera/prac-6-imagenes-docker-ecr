# Imagen base de Python
FROM python:3.9-slim

# Directorio de trabajo
WORKDIR /app

# Copiar los archivos de la aplicacion
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY webservice.py .

# Puerto de escucha
EXPOSE 5000

# Comando de inicio
CMD ["python", "webservice.py"]
