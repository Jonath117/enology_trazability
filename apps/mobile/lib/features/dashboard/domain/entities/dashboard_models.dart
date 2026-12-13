class ActiveAlertItem {
  const ActiveAlertItem({
    required this.id,
    required this.tipoAlerta,
    required this.severidad,
    required this.mensaje,
    required this.accionSugerida,
    required this.fechaGeneracion,
  });

  final String id;
  final String tipoAlerta;
  final String severidad;
  final String mensaje;
  final String accionSugerida;
  final DateTime fechaGeneracion;
}
