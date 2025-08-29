// Clase que representa un Servicio (ej: restaurante, farmacia, cajero)
class Servicio {
  String nombre;
  String direccion;
  double calificacion; // en escala de 0.0 a 5.0
  String tipo; // restaurante, farmacia, cajero
  
  Servicio(this.nombre, this.direccion, this.calificacion, this.tipo);

  // Método para mostrar la información del servicio con emojis y estilo
  void mostrarInfo() {
    String emoji = "";
    if (tipo.toLowerCase() == "restaurante") emoji = "🍽️";
    if (tipo.toLowerCase() == "farmacia") emoji = "💊";
    if (tipo.toLowerCase() == "cajero") emoji = "🏧";

    print("✨ $emoji $tipo: $nombre");
    print("   📍 Dirección: $direccion");
    print("   ⭐ Calificación: $calificacion / 5.0");
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━");
  }
}

void main() {
  // Lista de servicios disponibles
  List<Servicio> servicios = [
    Servicio("Restaurante La Sazón", "Calle 10 #5-30", 4.5, "restaurante"),
    Servicio("Farmacia Salud Total", "Carrera 7 #15-20", 4.8, "farmacia"),
    Servicio("Cajero Bancolombia", "Avenida 1 #45-67", 3.9, "cajero"),
    Servicio("Restaurante El Rincón", "Calle 12 #7-45", 4.2, "restaurante"),
    Servicio("Farmacia Drogas La Rebaja", "Calle 8 #12-33", 4.0, "farmacia"),
    Servicio("Cajero Davivienda", "Carrera 11 #30-21", 4.3, "cajero"),
  ];

  print("🌸 Bienvenida al Localizador de Servicios Cercanos 🌸\n");

  // 🔹 Simulación de búsqueda: tipo de servicio que el usuario quiere
  String busqueda = "farmacia"; // <- Cambiar por "restaurante" o "cajero"

  print("🔎 Buscando servicios de tipo: $busqueda...\n");

  // Filtrar los servicios por tipo
  List<Servicio> filtrados =
      servicios.where((s) => s.tipo.toLowerCase() == busqueda.toLowerCase()).toList();

  if (filtrados.isEmpty) {
    print("❌ Lo sentimos, no encontramos servicios de tipo '$busqueda' cerca de ti 💔");
  } else {
    print("🌟 Servicios disponibles en la categoría '$busqueda':\n");
    for (var servicio in filtrados) {
      servicio.mostrarInfo();
    }

    // Ordenar por calificación de mayor a menor
    filtrados.sort((a, b) => b.calificacion.compareTo(a.calificacion));

    print("\n💖 El mejor calificado en '$busqueda' es:\n");
    filtrados.first.mostrarInfo();
    print("✨ Recomendación hecha con cariño para ti 💕");
  }
}

