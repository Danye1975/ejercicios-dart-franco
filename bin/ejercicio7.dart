import 'dart:io';

/// Gestor de Gastos Personales
/// - Registrar gastos por categorías
/// - Guardar gastos en una lista
/// - Calcular totales por categoría y acumulado

void main() {
  print("✨ Bienvenido al Gestor de Gastos Personales ✨");

  // Lista donde se guardarán los gastos
  List<Map<String, dynamic>> gastos = [];

  // Categorías válidas con emoji
  Map<String, String> categorias = {
    "comida": "🍔",
    "transporte": "🚌",
    "entretenimiento": "🎬",
    "servicios": "💡"
  };

  while (true) {
    print("\nSeleccione una opción:");
    print("1. ➕ Registrar gasto");
    print("2. 📊 Ver reporte de gastos");
    print("3. 🚪 Salir");

    stdout.write("👉 Opción: ");
    String? opcion = stdin.readLineSync();

    if (opcion == "1") {
      // Registrar gasto
      print("\nCategorías disponibles:");
      categorias.forEach((cat, emoji) {
        print(" - $emoji $cat");
      });

      stdout.write("Ingrese la categoría: ");
      String? categoria = stdin.readLineSync()?.toLowerCase();

      if (categoria == null || !categorias.containsKey(categoria)) {
        print("⚠️ Categoría inválida.");
        continue;
      }

      stdout.write("Ingrese el monto del gasto: ");
      double? monto = double.tryParse(stdin.readLineSync() ?? "");

      if (monto == null || monto <= 0) {
        print("⚠️ Monto inválido.");
        continue;
      }

      // Guardar gasto
      gastos.add({"categoria": categoria, "monto": monto});
      print("✅ Gasto registrado: ${categorias[categoria]} $categoria - \$$monto");

    } else if (opcion == "2") {
      // Reporte
      if (gastos.isEmpty) {
        print("\n⚠️ No hay gastos registrados aún.");
        continue;
      }

      // Totales por categoría
      Map<String, double> totalesPorCategoria = {
        for (var cat in categorias.keys) cat: 0.0
      };

      double gastoTotal = 0;

      for (var gasto in gastos) {
        String cat = gasto["categoria"];
        double monto = gasto["monto"];
        totalesPorCategoria[cat] = (totalesPorCategoria[cat] ?? 0) + monto;
        gastoTotal += monto;
      }

      print("\n📊 === Reporte de Gastos ===");
      totalesPorCategoria.forEach((categoria, total) {
        print("${categorias[categoria]} ${categoria[0].toUpperCase()}${categoria.substring(1)}: \$${total.toStringAsFixed(2)}");
      });
      print("💵 Gasto total acumulado: \$${gastoTotal.toStringAsFixed(2)}");

    } else if (opcion == "3") {
      print("👋 Saliendo del gestor de gastos. ¡Hasta luego!");
      break;
    } else {
      print("⚠️ Opción inválida.");
    }
  }
}

