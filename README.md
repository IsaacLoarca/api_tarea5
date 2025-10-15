# Mapa Hola Mundo con Flask 🗺️

Una aplicación web simple que muestra un mapa interactivo con el mensaje "Hola Mundo" usando Flask y Leaflet.

## 🚀 Características

- **Mapa interactivo** usando Leaflet y OpenStreetMap
- **API REST** para obtener datos del mapa y marcadores
- **Interfaz moderna** con diseño responsivo
- **Marcadores personalizados** con popups informativos
- **Coordenadas de Guatemala** como ubicación predeterminada

## 📋 Requisitos

- Python 3.7 o superior
- Flask 2.3.3
- Conexión a internet (para cargar los tiles del mapa)

## 🔧 Instalación

### Opción 1: Ejecución Local

1. **Instalar dependencias:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Ejecutar la aplicación:**
   ```bash
   python app.py
   ```

3. **Abrir en el navegador:**
   ```
   http://localhost:5000
   ```

### Opción 2: Docker (Recomendado) 🐳

1. **Construir y ejecutar con el script automático:**
   ```bash
   ./build-and-run.sh
   ```

2. **O ejecutar manualmente:**
   ```bash
   # Construir la imagen
   docker build -t hola-mundo-mapa .
   
   # Ejecutar el contenedor
   docker run -d -p 5000:5000 --name hola-mundo-mapa-container hola-mundo-mapa
   ```

3. **Usar Docker Compose:**
   ```bash
   docker-compose up -d
   ```

4. **Abrir en el navegador:**
   ```
   http://localhost:5000
   ```

## 🛠️ Estructura del Proyecto

```
api_tarea5/
├── app.py                 # Aplicación principal Flask
├── requirements.txt       # Dependencias de Python
├── Dockerfile            # Configuración para Docker
├── docker-compose.yml    # Configuración para Docker Compose
├── .dockerignore         # Archivos ignorados por Docker
├── build-and-run.sh      # Script para construir y ejecutar
├── templates/
│   └── index.html       # Plantilla HTML con el mapa
└── README.md            # Este archivo
```

## 🌐 Endpoints de la API

### GET `/`
Muestra la página principal con el mapa interactivo.

### GET `/api/hello`
Retorna información básica del mapa en formato JSON:
```json
{
    "message": "Hola Mundo",
    "coordinates": {
        "lat": 14.6349,
        "lng": -90.5069
    },
    "zoom": 10
}
```

### GET `/api/markers`
Retorna los marcadores para mostrar en el mapa:
```json
[
    {
        "lat": 14.6349,
        "lng": -90.5069,
        "title": "Hola Mundo",
        "description": "¡Saludos desde Guatemala!"
    }
]
```

## 🗺️ Funcionalidades del Mapa

- **Zoom y navegación** interactiva
- **Marcadores con popups** informativos
- **Coordenadas en tiempo real**
- **Diseño responsivo** para móviles y escritorio
- **Información detallada** sobre la ubicación actual

## 🎨 Personalización

Puedes personalizar fácilmente:

- **Coordenadas iniciales**: Modifica `coordinates` en `/api/hello`
- **Marcadores**: Agrega más ubicaciones en `/api/markers`
- **Estilos**: Edita el CSS en `templates/index.html`
- **Mensajes**: Cambia los textos en los endpoints de la API

## 🔍 Ejemplo de Uso

1. La aplicación se inicia en `http://localhost:5000`
2. Se carga un mapa centrado en Guatemala
3. Se muestran marcadores con el mensaje "Hola Mundo"
4. Los usuarios pueden hacer zoom, navegar e interactuar con los marcadores
5. La información del mapa se actualiza dinámicamente

## 🤝 Contribuir

¡Las contribuciones son bienvenidas! Siéntete libre de:

- Agregar nuevas funcionalidades
- Mejorar el diseño
- Optimizar el código
- Agregar más marcadores o ubicaciones

## � Comandos Docker Útiles

```bash
# Ver contenedores en ejecución
docker ps

# Ver logs del contenedor
docker logs hola-mundo-mapa-container

# Detener el contenedor
docker stop hola-mundo-mapa-container

# Eliminar el contenedor
docker rm hola-mundo-mapa-container

# Eliminar la imagen
docker rmi hola-mundo-mapa

# Acceder al contenedor (debugging)
docker exec -it hola-mundo-mapa-container /bin/bash
```

## �📄 Licencia

Este proyecto es de uso libre para fines educativos.