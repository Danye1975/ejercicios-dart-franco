import 'dart:io';

/// 🌸 Registro de Usuario Amigable 🌸
/// - Pide nombre de usuario, contraseña, email, edad y teléfono.
/// - Contraseña: mínimo 8 caracteres.
/// - Email: debe contener "@".
/// - Edad: mayor de 13 años.
/// - Teléfono: exactamente 10 dígitos.

void main() {
  print("✨ Bienvenida al Registro de Usuario ✨");
  print("Por favor completa la información con mucho cuidado 💕\n");

  // 📝 Nombre de usuario
  stdout.write("👩‍💻 Ingresa tu nombre de usuario: ");
  String username = stdin.readLineSync() ?? "";

  // 🔑 Contraseña
  stdout.write("🔒 Ingresa tu contraseña (mínimo 8 caracteres): ");
  String password = stdin.readLineSync() ?? "";
  if (password.length < 8) {
    print("⚠️ Oops... Tu contraseña debe tener al menos 8 caracteres. Intenta nuevamente 🌷");
    return;
  }

  // 📧 Email
  stdout.write("📧 Ingresa tu correo electrónico: ");
  String email = stdin.readLineSync() ?? "";
  if (!email.contains("@")) {
    print("⚠️ El correo ingresado no es válido, recuerda incluir '@'. 💌");
    return;
  }

  // 🎂 Edad
  stdout.write("🎂 Ingresa tu edad: ");
  int? age = int.tryParse(stdin.readLineSync() ?? "");
  if (age == null || age <= 13) {
    print("⚠️ Debes tener más de 13 años para registrarte. 💡");
    return;
  }

  // 📱 Teléfono
  stdout.write("📱 Ingresa tu número de teléfono (10 dígitos): ");
  String phone = stdin.readLineSync() ?? "";
  if (phone.length != 10 || int.tryParse(phone) == null) {
    print("⚠️ El teléfono debe contener exactamente 10 dígitos numéricos. 📞");
    return;
  }

  // 🎉 Si todas las validaciones pasan
  print("\n💖 ¡Registro exitoso! 💖");
  print("👩 Usuario: $username");
  print("📧 Correo: $email");
  print("🎂 Edad: $age años");
  print("📱 Teléfono: $phone");
  print("\n🌷 Gracias por registrarte, ahora ya formas parte de nuestra comunidad ✨");
}

