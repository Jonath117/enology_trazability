/// Pure-Dart OIV/IBNORCA validator for pre-harvest grape maturity sampling (HU-06).
final class MaturityValidator {
  const MaturityValidator._();

  static String? validate({
    required double brix,
    required double ph,
    required double acidezTotalGl,
    required String estadoSanitario,
  }) {
    if (brix < 5.0 || brix > 35.0) {
      return 'Los grados °Brix deben estar entre 5.0 y 35.0.';
    }
    if (ph < 2.00 || ph > 5.00) {
      return 'El pH debe estar entre 2.00 y 5.00.';
    }
    if (acidezTotalGl <= 0) {
      return 'La acidez total (g/L) debe ser mayor que cero.';
    }
    final sanitario = estadoSanitario.trim();
    if (sanitario.isEmpty || sanitario.length > 120) {
      return 'El estado sanitario es obligatorio (máx. 120 caracteres).';
    }
    return null;
  }
}
