# Taller 1: Dart + Gitflow

Aplicación CRUD por consola en Dart para gestionar el catálogo de productos de una tienda.

## 📋 Descripción

Este proyecto permite **crear, listar, actualizar y eliminar** productos desde la terminal, aplicando:

- Listas (`List<Map<String, dynamic>>`)
- Mapas (cada producto es un `Map`)
- Ciclos (`while` para mantener el menú activo)
- Estructuras `switch-case` (para manejar las opciones del menú)

## 🛠️ Requisitos

- [Dart SDK](https://dart.dev/get-dart) instalado
- Git

## 🚀 Cómo ejecutar el proyecto

```bash
git clone https://github.com/tu-usuario/tienda_crud.git
cd tienda_crud
dart run
```

## 📖 Uso

Al ejecutar el programa se muestra el siguiente menú:

```
===== MENÚ TIENDA =====
1. Agregar producto
2. Listar productos
3. Actualizar producto
4. Eliminar producto
5. Salir
```

### 1. Agregar producto
Solicita nombre, precio y cantidad disponible. Valida que los campos no estén vacíos y que precio/cantidad sean números válidos.

### 2. Listar productos
Muestra todos los productos registrados con su número de índice, nombre, precio y cantidad.

### 3. Actualizar producto
Pide el número del producto a actualizar. Permite modificar nombre, precio y/o cantidad; si se deja un campo vacío (Enter sin escribir nada), se conserva el valor anterior.

### 4. Eliminar producto
Pide el número del producto a eliminar y lo remueve de la lista.

### 5. Salir
Finaliza el programa.

## 📁 Estructura del proyecto

```
tienda_crud/
├── bin/
│   └── tienda_crud.dart   # Lógica principal del CRUD
├── pubspec.yaml
└── README.md
```

## 🌿 Flujo de trabajo (Gitflow)

Este proyecto se desarrolló siguiendo Gitflow:

- **`main`**: versión estable del proyecto
- **`develop`**: rama de integración de funcionalidades
- **`feature/*`**: una rama por cada funcionalidad del CRUD (agregar, listar, actualizar, eliminar, menú)

Cada funcionalidad se desarrolló en su propia rama `feature/` y se fusionó a `develop` mediante commits concretos por módulo.

## ✅ Validaciones implementadas

- Nombre no puede estar vacío
- Precio y cantidad deben ser numéricos y no negativos
- Número de producto fuera de rango al actualizar/eliminar
- Actualización parcial: solo se modifican los campos indicados por el usuario

## 👤 Autor

Juan Pablo Serna Martínez