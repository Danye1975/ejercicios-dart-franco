import 'dart:io';

/// 🌸 Gestor de Contactos Femenino 🌸
/// - Almacena información de 5 contactos (nombre, teléfono, email).
/// - Muestra todos los contactos registrados.
/// - Permite buscar un contacto por nombre.
/// - Muestra la cantidad de contactos almacenados.

void main() {
  // 📒 Lista que almacenará los contactos (cada contacto es un Map)
  List<Map<String, String>> contactos = [];

  print("✨ Bienvenida a tu Gestor de Contactos ✨");
  print("Aquí podrás registrar hasta 5 contactos con mucho estilo. 💕");

  // 📝 Registro de 5 contactos
  for (int i = 1; i <= 5; i++) {
    print("\n🌼 Registro del contacto #$i 🌼");

    stdout.write("👩‍💻 Ingresa el nombre: ");
    String? nombre = stdin.readLineSync();

    stdout.write("📱 Ingresa el teléfono: ");
    String? telefono = stdin.readLineSync();

    stdout.write("📧 Ingresa el email: ");
    String? email = stdin.readLineSync();

    // ✅ Validamos entradas
    if (nombre == null || telefono == null || email == null ||
        nombre.isEmpty || telefono.isEmpty || email.isEmpty) {
      print("⚠️ Entrada inválida. El contacto no fue guardado. Intenta nuevamente 🌷");
      continue; // pasa al siguiente contacto
    }

    // 💾 Guardamos el contacto en la lista
    contactos.add({
      "nombre": nombre,
      "telefono": telefono,
      "email": email,
    });

    print("💖 Contacto guardado con éxito: $nombre");
  }

  // 📋 Mostrar todos los contactos registrados
  print("\n📒 Lista de contactos registrados:");
  for (var contacto in contactos) {
    print("• ${contacto['nombre']} | 📱 ${contacto['telefono']} | 📧 ${contacto['email']}");
  }

  // 📊 Mostrar cantidad de contactos
  print("\n👥 Total de contactos registrados: ${contactos.length}");

  // 🔎 Búsqueda de un contacto por nombre
  stdout.write("\n🔍 Ingresa un nombre para buscar: ");
  String? buscar = stdin.readLineSync();

  if (buscar != null && buscar.isNotEmpty) {
    // Se busca ignorando mayúsculas/minúsculas
    var resultado = contactos.where(
      (c) => c['nombre']!.toLowerCase() == buscar.toLowerCase()
    ).toList();

    if (resultado.isNotEmpty) {
      print("\n💐 Contacto encontrado:");
      for (var c in resultado) {
        print("⭐ ${c['nombre']} | 📱 ${c['telefono']} | 📧 ${c['email']}");
      }
    } else {
      print("🙈 No se encontró un contacto con ese nombre.");
    }
  } else {
    print("⚠️ No se ingresó un nombre válido.");
  }

  print("\n🌸 Gracias por usar tu Gestor de Contactos 🌸");
}

