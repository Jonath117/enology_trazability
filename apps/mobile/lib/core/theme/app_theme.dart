import 'package:material_ui/material_ui.dart';

/// Tema oficial Material Design 3 optimizado para trabajo en viñedo y nave de tanques:
/// - Paleta vitivinícola de alto contraste (legible >= 400 nits bajo luz solar).
/// - Áreas táctiles mínimas de 48 x 48 dp para operación con una sola mano (ADR-004).
abstract final class AppTheme {
  static const Color winePrimary = Color(0xFF5B131E);
  static const Color wineSurface = Color(0xFFFAF6F5);
  static const Color statusOk = Color(0xFF2E7D32);
  static const Color statusWarning = Color(0xFFF57F17);
  static const Color statusCritical = Color(0xFFC62828);

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: winePrimary,
      primary: winePrimary,
      surface: wineSurface,
      error: statusCritical,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: wineSurface,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
