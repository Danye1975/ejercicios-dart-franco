import 'dart:io';

/// Calculadora de Tarifas de Transporte
/// Cada transporte tiene:
/// - Una tarifa base (mínimo a pagar).
/// - Un costo por kilómetro recorrido.

/// Clase abstracta que define un transporte
abstract class Transporte {
  String nombre;
  String emoji; // 💡 Nuevo: emoji representativo
  double tarifaBase;
  double costoPorKm;

  Transporte(this.nombre, this.emoji, this.tarifaBase, this.costoPorKm);

  /// Método para calcular el costo según la distancia recorrida
  double calcularCosto(double km) {
    return tarifaBase + (costoPorKm * km);
  }
}

/// Clase para Bus
class Bus extends Transporte {
  Bus() : super("Bus", "🚍", 2000, 300); 
}

/// Clase para Metro
class Metro extends Transporte {
  Metro() : super("Metro", "🚇", 2500, 250);
}

/// Clase para Taxi
class Taxi extends Transporte {
  Taxi() : super("Taxi", "🚕", 4000, 800);
}

/// Clase para Aplicación Móvil
class AppMovil extends Transporte {
  AppMovil() : super("Aplicación Móvil", "📱🚗", 5000, 1000);
}

void main() {
  print("✨ Bienvenido a la Calculadora de Transporte ✨\n");

  // Crear lista de transportes
  List<Transporte> transportes = [Bus(), Metro(), Taxi(), AppMovil()];

  // Mostrar menú
  print("Selecciona tu medio de transporte favorito:");
  for (int i = 0; i < transportes.length; i++) {
    print("${i + 1}. ${transportes[i].emoji} ${transportes[i].nombre}");
  }

  stdout.write("\n👉 Ingresa tu opción: ");
  int? opcion = int.tryParse(stdin.readLineSync() ?? "");

  if (opcion == null || opcion < 1 || opcion > transportes.length) {
    print("⚠️ Opción inválida. Intenta de nuevo.");
    return;
  }

  Transporte seleccionado = transportes[opcion - 1];

  // Pedir distancia
  stdout.write("📏 Ingresa la distancia en km: ");
  double? km = double.tryParse(stdin.readLineSync() ?? "");

  if (km == null || km <= 0) {
    print("⚠️ Distancia inválida. Debe ser un número mayor que 0.");
    return;
  }

  // Calcular costo
  double costo = seleccionado.calcularCosto(km);

  // Mostrar resultado
  print("\n===============================");
  print("🚖 Medio: ${seleccionado.emoji} ${seleccionado.nombre}");
  print("📏 Distancia: $km km");
  print("💰 Costo total: \$${costo.toStringAsFixed(2)} COP");
  print("===============================");
  print("\n✨ ¡Gracias por usar nuestra calculadora! ✨");
}

