#!/bin/bash

# Script para construir y ejecutar el contenedor Docker

echo "🐳 Construyendo la imagen Docker para Hola Mundo Mapa..."

# Construir la imagen
docker build -t hola-mundo-mapa .

if [ $? -eq 0 ]; then
    echo "✅ Imagen construida exitosamente!"
    
    echo "🚀 Ejecutando el contenedor..."
    
    # Ejecutar el contenedor
    docker run -d \
        --name hola-mundo-mapa-container \
        -p 5000:5000 \
        --restart unless-stopped \
        hola-mundo-mapa
    
    if [ $? -eq 0 ]; then
        echo "✅ Contenedor ejecutándose exitosamente!"
        echo "🌐 La aplicación está disponible en: http://localhost:5000"
        echo ""
        echo "📋 Comandos útiles:"
        echo "  - Ver logs: docker logs hola-mundo-mapa-container"
        echo "  - Detener: docker stop hola-mundo-mapa-container"
        echo "  - Eliminar: docker rm hola-mundo-mapa-container"
        echo "  - Ver estado: docker ps"
    else
        echo "❌ Error al ejecutar el contenedor"
        exit 1
    fi
else
    echo "❌ Error al construir la imagen"
    exit 1
fi