import 'dart:io';

/// Clase que representa a un estudiante
class Estudiante {
  String nombre;
  String id;
  List<double> calificaciones = [];

  Estudiante(this.nombre, this.id);

  /// Agregar una calificación
  void agregarCalificacion(double nota) {
    if (nota >= 0 && nota <= 5) {
      calificaciones.add(nota);
    } else {
      print("⚠️ La nota debe estar entre 0.0 y 5.0");
    }
  }

  /// Calcular promedio
  double calcularPromedio() {
    if (calificaciones.isEmpty) return 0.0;
    double suma = calificaciones.reduce((a, b) => a + b);
    return suma / calificaciones.length;
  }

  /// Estado (aprobado o reprobado)
  bool aprobo() => calcularPromedio() >= 3.0;

  /// Generar reporte
  String generarReporte() {
    return '''
📘 Estudiante: $nombre
🆔 ID: $id
📝 Calificaciones: ${calificaciones.isEmpty ? "Ninguna" : calificaciones.join(", ")}
📊 Promedio: ${calcularPromedio().toStringAsFixed(2)}
✅ Estado: ${aprobo() ? "APROBADO" : "REPROBADO"}
-----------------------------------------
''';
  }
}

void main() {
  List<Estudiante> estudiantes = [];

  print("=== 🎓 Sistema de Calificaciones Estudiantil ===");

  while (true) {
    print("\nMenú:");
    print("1. ➕ Registrar estudiante");
    print("2. ✏️ Agregar calificaciones");
    print("3. 📄 Mostrar reportes individuales");
    print("4. 📊 Ver estadísticas del grupo");
    print("5. 🚪 Salir");
    stdout.write("👉 Seleccione una opción: ");
    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case "1":
        // Registrar estudiante
        stdout.write("Ingrese el nombre del estudiante: ");
        String? nombre = stdin.readLineSync();

        stdout.write("Ingrese el ID del estudiante: ");
        String? id = stdin.readLineSync();

        if (nombre != null && id != null) {
          // Validar duplicado
          if (estudiantes.any((e) => e.id == id)) {
            print("⚠️ Ya existe un estudiante con ese ID.");
          } else {
            estudiantes.add(Estudiante(nombre, id));
            print("✅ Estudiante registrado con éxito.");
          }
        }
        break;

      case "2":
        // Agregar calificaciones
        if (estudiantes.isEmpty) {
          print("⚠️ No hay estudiantes registrados.");
          break;
        }

        print("\nSeleccione un estudiante:");
        for (int i = 0; i < estudiantes.length; i++) {
          print("${i + 1}. ${estudiantes[i].nombre}");
        }
        stdout.write("👉 Opción: ");
        int? index = int.tryParse(stdin.readLineSync() ?? "");

        if (index == null || index < 1 || index > estudiantes.length) {
          print("⚠️ Estudiante no válido.");
          break;
        }

        stdout.write("Ingrese la calificación (0.0 - 5.0): ");
        double? nota = double.tryParse(stdin.readLineSync() ?? "");

        if (nota == null) {
          print("⚠️ Entrada inválida.");
        } else {
          estudiantes[index - 1].agregarCalificacion(nota);
          print("✅ Calificación agregada.");
        }
        break;

      case "3":
        // Reportes individuales
        if (estudiantes.isEmpty) {
          print("⚠️ No hay estudiantes registrados.");
        } else {
          for (var est in estudiantes) {
            print(est.generarReporte());
          }
        }
        break;

      case "4":
        // Estadísticas del grupo
        if (estudiantes.isEmpty) {
          print("⚠️ No hay estudiantes registrados.");
          break;
        }

        double promedioGeneral = estudiantes
                .map((e) => e.calcularPromedio())
                .reduce((a, b) => a + b) /
            estudiantes.length;

        int aprobados = estudiantes.where((e) => e.aprobo()).length;
        int reprobados = estudiantes.length - aprobados;

        print("\n📊 Estadísticas del Grupo:");
        print("👨‍🎓 Número de estudiantes: ${estudiantes.length}");
        print("📈 Promedio general: ${promedioGeneral.toStringAsFixed(2)}");
        print("✅ Aprobados: $aprobados");
        print("❌ Reprobados: $reprobados");
        break;

      case "5":
        print("👋 Saliendo del sistema...");
        return;

      default:
        print("⚠️ Opción inválida. Intente nuevamente.");
    }
  }
}

