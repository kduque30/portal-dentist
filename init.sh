#!/bin/bash

# Script de Inicialización de Entorno SDD y Proyecto Angular

echo "========================================="
echo "  Inicializando Entorno de Desarrollo   "
echo "========================================="

# 1. Verificar Node.js y npm
if ! command -v node &> /dev/null; then
    echo "❌ Error: Node.js no está instalado."
    exit 1
fi
echo "✔ Node.js detectado: $(node -v)"

# 2. Verificar dependencias de npm
if [ ! -d "node_modules" ]; then
    echo "📦 Instalando dependencias del proyecto..."
    npm install
else
    echo "✔ Carpeta node_modules detectada."
fi

# 3. Validar archivos de la metodología SDD
echo "📂 Verificando archivos de Spec Driven Development..."

if [ -f "feature_list.json" ]; then
    echo "  ✔ feature_list.json encontrado."
else
    echo "  ❌ Error: feature_list.json no existe."
    exit 1
fi

if [ -f "progress/current.md" ]; then
    echo "  ✔ progress/current.md encontrado."
else
    echo "  ❌ Error: progress/current.md no existe."
    exit 1
fi

if [ -d "specs/templates" ]; then
    echo "  ✔ specs/templates/ encontrado."
else
    echo "  ❌ Error: Carpetas de especificaciones no encontradas."
    exit 1
fi

echo "========================================="
echo "🎉 ¡Inicialización completada con éxito! "
echo "========================================="
exit 0
