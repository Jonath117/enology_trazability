class FermentationLot {
  const FermentationLot({
    required this.id,
    required this.parametroFermentacionId,
    required this.recipienteActualId,
    required this.codigoLote,
    required this.variedadUva,
    required this.etapaActual,
    required this.volumenActualLitros,
    required this.fechaInicio,
  });

  final String id;
  final String parametroFermentacionId;
  final String? recipienteActualId;
  final String codigoLote;
  final String variedadUva;
  final String etapaActual;
  final double volumenActualLitros;
  final DateTime fechaInicio;
}

class FermentationProfile {
  const FermentationProfile({
    required this.id,
    required this.nombrePerfil,
    required this.estiloVino,
    required this.tempMinC,
    required this.tempMaxC,
    required this.deltaDensidadMinDiaria,
    required this.frecuenciaMedicionHoras,
  });

  final String id;
  final String nombrePerfil;
  final String estiloVino;
  final double tempMinC;
  final double tempMaxC;
  final double deltaDensidadMinDiaria;
  final int frecuenciaMedicionHoras;
}

class FermentationReading {
  const FermentationReading({
    required this.id,
    required this.loteVinoId,
    required this.usuarioId,
    required this.fechaMedicion,
    required this.temperaturaC,
    required this.densidadGl,
    required this.frioActivado,
    this.observaciones,
  });

  final String id;
  final String loteVinoId;
  final String usuarioId;
  final DateTime fechaMedicion;
  final double temperaturaC;
  final double densidadGl;
  final bool frioActivado;
  final String? observaciones;
}

class OperationalAlertItem {
  const OperationalAlertItem({
    required this.id,
    required this.tipoAlerta,
    required this.severidad,
    required this.mensaje,
    required this.accionSugerida,
    required this.fechaGeneracion,
    required this.atendida,
    this.medicionFermentacionId,
    this.loteVinoId,
    this.codigoLote,
  });

  final String id;
  final String? medicionFermentacionId;
  final String? loteVinoId;
  final String? codigoLote;
  final String tipoAlerta;
  final String severidad;
  final String mensaje;
  final String accionSugerida;
  final DateTime fechaGeneracion;
  final bool atendida;
}
