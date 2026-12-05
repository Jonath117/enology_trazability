/// Pure-Dart domain validators for Sprint 1 catalogs and user management (HU-02 / HU-03).
final class CatalogValidators {
  const CatalogValidators._();

  static const validVesselTypes = {
    'TANQUE_ACERO',
    'GRUPO_BARRICAS',
    'CUBA_HORMIGON',
  };

  static const validVesselMaterials = {
    'ACERO_INOX',
    'ROBLE_FRANCES',
    'ROBLE_AMERICANO',
    'ROBLE_MIXTO',
  };

  static const validWineStyles = {
    'BLANCO',
    'ROSADO',
    'TINTO_JOVEN',
    'TINTO_CRIANZA',
    'ESPUMOSO',
    'DULCE_NATURAL',
  };

  static const validUserRoles = {
    'OPERARIO',
    'ENOLOGO_JEFE',
  };

  static String? validateVessel({
    required String codigo,
    required String tipo,
    required String materialRoble,
    required int cantidadUnidades,
    required double capacidadLitros,
    double volumenOcupadoLitros = 0.0,
  }) {
    final trimmed = codigo.trim();
    if (trimmed.isEmpty) {
      return 'El código del recipiente es obligatorio.';
    }
    if (trimmed.length > 60) {
      return 'El código del recipiente no puede exceder 60 caracteres.';
    }
    if (!validVesselTypes.contains(tipo)) {
      return 'Tipo de recipiente inválido.';
    }
    if (!validVesselMaterials.contains(materialRoble)) {
      return 'Material de recipiente inválido.';
    }
    if (cantidadUnidades < 1) {
      return 'La cantidad de unidades debe ser al menos 1.';
    }
    if (capacidadLitros <= 0) {
      return 'La capacidad en litros debe ser mayor que cero.';
    }
    if (volumenOcupadoLitros < 0 || volumenOcupadoLitros > capacidadLitros) {
      return 'El volumen ocupado debe estar entre 0 y la capacidad total.';
    }
    return null;
  }

  static String? validateFermentationProfile({
    required String nombrePerfil,
    required String estiloVino,
    required double tempMinC,
    required double tempMaxC,
    required double deltaDensidadMinDiaria,
    required int frecuenciaMedicionHoras,
  }) {
    final trimmed = nombrePerfil.trim();
    if (trimmed.isEmpty) {
      return 'El nombre del perfil es obligatorio.';
    }
    if (trimmed.length > 120) {
      return 'El nombre del perfil no puede exceder 120 caracteres.';
    }
    if (!validWineStyles.contains(estiloVino)) {
      return 'Estilo de vino inválido.';
    }
    if (tempMinC < 0 || tempMinC > 45 || tempMaxC < 0 || tempMaxC > 45) {
      return 'Las temperaturas deben estar entre 0.0 °C y 45.0 °C.';
    }
    if (tempMinC >= tempMaxC) {
      return 'La temperatura mínima debe ser menor a la temperatura máxima.';
    }
    if (deltaDensidadMinDiaria <= 0) {
      return 'La caída mínima diaria de densidad debe ser mayor que cero.';
    }
    if (frecuenciaMedicionHoras < 1 || frecuenciaMedicionHoras > 24) {
      return 'La frecuencia de medición debe estar entre 1 y 24 horas.';
    }
    return null;
  }

  static String? validateNewUser({
    required String nombre,
    required String apellido,
    required String correo,
    required String password,
    required String rol,
  }) {
    if (nombre.trim().isEmpty || nombre.trim().length > 100) {
      return 'El nombre es obligatorio (máx. 100 caracteres).';
    }
    if (apellido.trim().isEmpty || apellido.trim().length > 100) {
      return 'El apellido es obligatorio (máx. 100 caracteres).';
    }
    final normalizedEmail = correo.trim().toLowerCase();
    final emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (normalizedEmail.isEmpty ||
        normalizedEmail.length > 180 ||
        !emailPattern.hasMatch(normalizedEmail)) {
      return 'Ingresa un correo electrónico válido.';
    }
    if (password.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres.';
    }
    if (!validUserRoles.contains(rol)) {
      return 'El rol debe ser OPERARIO o ENOLOGO_JEFE.';
    }
    return null;
  }

  static String? validateParcela({
    required String nombreProveedor,
    required String codigoParcela,
    required String ubicacionVinedo,
    required String variedadPrincipal,
  }) {
    final providerTrimmed = nombreProveedor.trim();
    if (providerTrimmed.isEmpty || providerTrimmed.length > 120) {
      return 'El nombre del proveedor es obligatorio (máx. 120 caracteres).';
    }
    final codeTrimmed = codigoParcela.trim();
    if (codeTrimmed.isEmpty || codeTrimmed.length > 60) {
      return 'El código de parcela es obligatorio (máx. 60 caracteres).';
    }
    final locationTrimmed = ubicacionVinedo.trim();
    if (locationTrimmed.isEmpty || locationTrimmed.length > 150) {
      return 'La ubicación del viñedo es obligatoria (máx. 150 caracteres).';
    }
    final varietyTrimmed = variedadPrincipal.trim();
    if (varietyTrimmed.isEmpty || varietyTrimmed.length > 80) {
      return 'La variedad principal es obligatoria (máx. 80 caracteres).';
    }
    return null;
  }
}
