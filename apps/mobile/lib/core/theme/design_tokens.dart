import 'package:material_ui/material_ui.dart';

/// Paleta cromática del sistema de diseño "Bodega Industrial" (Stitch).
/// Optimizada exclusivamente para modo claro de alto contraste (>= 400 nits)
/// en viñedo y nave de fermentación.
abstract final class AppColors {
  // Brand & Accents
  static const Color primary = Color(0xFF722F37);
  static const Color primaryDeep = Color(0xFF561922);
  static const Color primaryFixed = Color(0xFFFFDADB);
  static const Color onPrimaryFixed = Color(0xFF3C0610);

  static const Color secondary = Color(0xFF4A1C28);
  static const Color secondaryMuted = Color(0xFF864E5A);
  static const Color secondaryFixed = Color(0xFFFFD9DF);
  static const Color onSecondaryFixed = Color(0xFF360C19);

  static const Color tertiary = Color(0xFF596B48);
  static const Color tertiaryDark = Color(0xFF233316);
  static const Color tertiaryFixed = Color(0xFFD5E9BE);
  static const Color onTertiaryFixed = Color(0xFF111F05);

  // Neutrals & Tonal Surfaces
  static const Color surface = Color(0xFFFAF9F6);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F0);
  static const Color surfaceContainer = Color(0xFFEFEEEB);
  static const Color surfaceContainerHigh = Color(0xFFE9E8E5);
  static const Color surfaceContainerHighest = Color(0xFFE3E2DF);
  static const Color surfaceDim = Color(0xFFDBDAD7);

  static const Color onSurface = Color(0xFF1A1C1A);
  static const Color onSurfaceVariant = Color(0xFF534343);
  static const Color textMuted = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E5E9);
  static const Color outline = Color(0xFF867273);
  static const Color outlineVariant = Color(0xFFD8C1C2);

  static const Color inverseSurface = Color(0xFF2F312F);
  static const Color inverseOnSurface = Color(0xFFF2F1EE);

  // Semantic Status Palette
  static const Color statusOk = Color(0xFF15803D);
  static const Color statusWarning = Color(0xFFB45309);
  static const Color statusCritical = Color(0xFFB91C1C);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
  static const Color statusPendingSync = Color(0xFF1D4ED8);
  static const Color statusOffline = Color(0xFF475569);
}

/// Escala de espaciado de 8 dp para retícula industrial móvil.
abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double gutter = 8.0;
  static const double md = 16.0;
  static const double margin = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

/// Radios de esquina del sistema "Bodega Industrial".
abstract final class AppRadii {
  static const double sm = 4.0;
  static const double control = 8.0;
  static const double card = 12.0;
  static const double sheet = 16.0;
  static const double full = 9999.0;
}

/// Escala tipográfica sobre Roboto nativo de Android (sin descarga de fuentes en red).
abstract final class AppTypography {
  static const List<FontFeature> tabularNumbers = [
    FontFeature.tabularFigures(),
  ];

  static const TextStyle displayMetric = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 38 / 32,
    letterSpacing: -0.64,
    fontFeatures: tabularNumbers,
  );

  static const TextStyle headlineLg = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    letterSpacing: -0.24,
  );

  static const TextStyle headlineMd = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
  );

  static const TextStyle headlineSm = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
  );

  static const TextStyle bodyLg = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
  );

  static const TextStyle bodyMd = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );

  static const TextStyle bodySm = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );

  static const TextStyle labelLg = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.14,
  );

  static const TextStyle labelMd = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.24,
  );

  static const TextStyle labelSm = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 14 / 11,
    letterSpacing: 0.33,
  );
}
