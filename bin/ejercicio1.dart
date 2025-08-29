import 'dart:io';

/// 🌸 Calculadora Femenina de Consumo de Datos 🌸
/// - Solicita al usuario la cantidad de datos consumidos en MB durante una semana.
/// - Calcula el promedio diario de consumo.
/// - Determina si ese consumo semanal puede hacer que supere un plan de 2GB mensuales.
/// - Estima cuántos días le quedarían de datos si mantiene ese ritmo de consumo.

void main() {
  // 📌 Definir el límite de datos del plan (2 GB en MB)
  const int planMensualMB = 2 * 1024; // 2048 MB
  const int diasDelMes = 30;

  print("✨ Bienvenida a tu Calculadora de Datos Móviles ✨");
  print("Este programa te ayudará a organizar mejor tu plan de datos. 📱💕\n");

  stdout.write("Por favor, ingresa la cantidad de datos que consumiste esta semana (en MB): ");
  String? entrada = stdin.readLineSync();

  // 🔎 Validamos la entrada del usuario
  if (entrada == null || entrada.isEmpty) {
    print("⚠️ Oops... No ingresaste un valor válido. Intenta de nuevo. 💡");
    return;
  }

  // 🔄 Convertimos la entrada a número
  double? consumoSemanal = double.tryParse(entrada);
  if (consumoSemanal == null || consumoSemanal < 0) {
    print("⚠️ Por favor, ingresa un número válido mayor o igual a 0. 🌷");
    return;
  }

  // 📊 Cálculo del promedio diario
  double promedioDiario = consumoSemanal / 7;

  // 📆 Estimación del consumo mensual (suponiendo mismo ritmo cada semana)
  double consumoMensualEstimado = promedioDiario * diasDelMes;

  // 🚨 Determinar si excede el plan
  bool excedePlan = consumoMensualEstimado > planMensualMB;

  // 🕒 Calcular cuántos días duraría el plan con ese consumo diario
  double diasDisponibles = planMensualMB / promedioDiario;

  // 🌼 Resultados con un estilo más femenino y positivo
  print("\n💖 Resultados personalizados para ti 💖");
  print("📌 Consumo semanal ingresado: ${consumoSemanal.toStringAsFixed(2)} MB");
  print("📌 Promedio diario de consumo: ${promedioDiario.toStringAsFixed(2)} MB");
  print("📌 Consumo mensual estimado: ${consumoMensualEstimado.toStringAsFixed(2)} MB");
  print("📌 Límite del plan: $planMensualMB MB (2 GB)");

  if (excedePlan) {
    print("🚨 Atención: Con este ritmo de consumo, ¡superarás tu plan de 2 GB! 🙈");
    print("🌸 Consejo: Intenta reducir un poquito tu uso para que no te quedes sin datos.");
  } else {
    print("🌟 ¡Excelente! Con este consumo, no superarás tu plan. 🎉");
    print("🌼 Sigue así, estás administrando muy bien tus datos. 💕");
  }

  print("⏳ Si mantienes este consumo, tu plan te durará aproximadamente "
      "${diasDisponibles.toStringAsFixed(0)} días. 🗓️");
}

