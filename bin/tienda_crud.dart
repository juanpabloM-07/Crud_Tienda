import 'dart:io';

// Lista de productos. Cada producto es un Map<String, dynamic>
// con las claves: 'nombre', 'precio', 'cantidad'.
List<Map<String, dynamic>> productos = [];

void main() {
  bool salir = false;

  while (!salir) {
    mostrarMenu();
    stdout.write('Selecciona una opción: ');
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        agregarProducto();
        break;
      case '2':
        listarProductos();
        break;
      case '3':
        actualizarProducto();
        break;
      case '4':
        eliminarProducto();
        break;
      case '5':
        salir = true;
        print('¡Hasta luego!');
        break;
      default:
        print('Opción no válida. Intenta de nuevo.\n');
    }
  }
}

void mostrarMenu() {
  print('\n===== MENÚ TIENDA =====');
  print('1. Agregar producto');
  print('2. Listar productos');
  print('3. Actualizar producto');
  print('4. Eliminar producto');
  print('5. Salir');
}

// ---------- AGREGAR ----------

void agregarProducto() {
  print('\n--- Agregar producto ---');

  stdout.write('Nombre del producto: ');
  String? nombre = stdin.readLineSync();
  if (nombre == null || nombre.trim().isEmpty) {
    print('Error: el nombre no puede estar vacío.');
    return;
  }

  double? precio = leerPrecio();
  if (precio == null) return;

  int? cantidad = leerCantidad();
  if (cantidad == null) return;

  productos.add({
    'nombre': nombre.trim(),
    'precio': precio,
    'cantidad': cantidad,
  });

  print('Producto "$nombre" agregado correctamente.');
}

double? leerPrecio() {
  stdout.write('Precio: ');
  String? entrada = stdin.readLineSync();
  double? precio = double.tryParse(entrada ?? '');
  if (precio == null || precio < 0) {
    print('Error: precio inválido.');
    return null;
  }
  return precio;
}

int? leerCantidad() {
  stdout.write('Cantidad disponible: ');
  String? entrada = stdin.readLineSync();
  int? cantidad = int.tryParse(entrada ?? '');
  if (cantidad == null || cantidad < 0) {
    print('Error: cantidad inválida.');
    return null;
  }
  return cantidad;
}

// ---------- LISTAR ----------

void listarProductos() {
  print('\n--- Listado de productos ---');

  if (productos.isEmpty) {
    print('No hay productos registrados.');
    return;
  }

  for (int i = 0; i < productos.length; i++) {
    Map<String, dynamic> p = productos[i];
    print('${i + 1}. Nombre: ${p['nombre']} | '
        'Precio: \$${p['precio']} | '
        'Cantidad: ${p['cantidad']}');
  }
}

// ---------- HELPER COMPARTIDO (actualizar/eliminar) ----------

int? seleccionarIndice(String accion) {
  if (productos.isEmpty) {
    print('No hay productos registrados.');
    return null;
  }

  listarProductos();
  stdout.write('Número del producto a $accion: ');
  String? entrada = stdin.readLineSync();
  int? numero = int.tryParse(entrada ?? '');

  if (numero == null || numero < 1 || numero > productos.length) {
    print('Error: número fuera de rango.');
    return null;
  }

  return numero - 1;
}

// ---------- ACTUALIZAR ----------

void actualizarProducto() {
  print('\n--- Actualizar producto ---');

  int? indice = seleccionarIndice('actualizar');
  if (indice == null) return;

  Map<String, dynamic> producto = productos[indice];

  stdout.write('Nuevo nombre (Enter para dejar "${producto['nombre']}"): ');
  String? nombre = stdin.readLineSync();
  if (nombre != null && nombre.trim().isNotEmpty) {
    producto['nombre'] = nombre.trim();
  }

  stdout.write('Nuevo precio (Enter para dejar "${producto['precio']}"): ');
  String? precioEntrada = stdin.readLineSync();
  if (precioEntrada != null && precioEntrada.trim().isNotEmpty) {
    double? precio = double.tryParse(precioEntrada);
    if (precio != null && precio >= 0) {
      producto['precio'] = precio;
    } else {
      print('Precio inválido, se mantiene el valor anterior.');
    }
  }

  stdout.write(
      'Nueva cantidad (Enter para dejar "${producto['cantidad']}"): ');
  String? cantidadEntrada = stdin.readLineSync();
  if (cantidadEntrada != null && cantidadEntrada.trim().isNotEmpty) {
    int? cantidad = int.tryParse(cantidadEntrada);
    if (cantidad != null && cantidad >= 0) {
      producto['cantidad'] = cantidad;
    } else {
      print('Cantidad inválida, se mantiene el valor anterior.');
    }
  }

  print('Producto actualizado correctamente.');
}

// ---------- ELIMINAR ----------

void eliminarProducto() {
  print('\n--- Eliminar producto ---');

  int? indice = seleccionarIndice('eliminar');
  if (indice == null) return;

  String nombre = productos[indice]['nombre'];
  productos.removeAt(indice);
  print('Producto "$nombre" eliminado correctamente.');
}