class ParcelaOption {
  const ParcelaOption({
    required this.id,
    required this.codigoParcela,
    required this.variedadPrincipal,
  });

  final String id;
  final String codigoParcela;
  final String variedadPrincipal;
}

class AvailableVesselOption {
  const AvailableVesselOption({
    required this.id,
    required this.codigoRecipiente,
    required this.capacidadLitros,
    required this.volumenOcupadoLitros,
  });

  final String id;
  final String codigoRecipiente;
  final double capacidadLitros;
  final double volumenOcupadoLitros;
}

class ProfileOption {
  const ProfileOption({
    required this.id,
    required this.nombrePerfil,
  });

  final String id;
  final String nombrePerfil;
}

class EncubadoOptions {
  const EncubadoOptions({
    required this.vessels,
    required this.profiles,
  });

  final List<AvailableVesselOption> vessels;
  final List<ProfileOption> profiles;
}

class GrapeReception {
  const GrapeReception({
    required this.id,
    required this.proveedorParcelaId,
    this.muestreoMadurezId,
    required this.loteVinoId,
    required this.usuarioId,
    required this.fechaRecepcion,
    required this.variedadUva,
    required this.modoPesaje,
    required this.tipoContenedor,
    required this.taraReferenciaContenedorKg,
    required this.cantidadUnidadesTotales,
    required this.pesoBrutoTotalKg,
    required this.taraTotalKg,
    required this.pesoNetoTotalKg,
    required this.brixIngreso,
    required this.phIngreso,
    required this.acidezIngresoGl,
    required this.estado,
  });

  final String id;
  final String proveedorParcelaId;
  final String? muestreoMadurezId;
  final String? loteVinoId;
  final String usuarioId;
  final DateTime fechaRecepcion;
  final String variedadUva;
  final String modoPesaje;
  final String tipoContenedor;
  final double taraReferenciaContenedorKg;
  final int cantidadUnidadesTotales;
  final double pesoBrutoTotalKg;
  final double taraTotalKg;
  final double pesoNetoTotalKg;
  final double? brixIngreso;
  final double? phIngreso;
  final double? acidezIngresoGl;
  final String estado;
}

class ReceptionWeighing {
  const ReceptionWeighing({
    required this.id,
    required this.recepcionUvaId,
    required this.numeroPesada,
    required this.unidadesEnPesada,
    required this.pesoBrutoKg,
    required this.taraAplicadaKg,
    required this.pesoNetoKg,
    required this.fechaPesada,
  });

  final String id;
  final String recepcionUvaId;
  final int numeroPesada;
  final int unidadesEnPesada;
  final double pesoBrutoKg;
  final double taraAplicadaKg;
  final double pesoNetoKg;
  final DateTime fechaPesada;
}

class MaturitySample {
  const MaturitySample({
    required this.id,
    required this.proveedorParcelaId,
    required this.codigoParcela,
    required this.usuarioId,
    required this.fechaMuestreo,
    required this.variedadUva,
    required this.gradosBrix,
    required this.ph,
    required this.acidezTotalGl,
    required this.estadoSanitario,
    required this.autorizadoCosecha,
    this.observaciones,
  });

  final String id;
  final String proveedorParcelaId;
  final String codigoParcela;
  final String usuarioId;
  final DateTime fechaMuestreo;
  final String variedadUva;
  final double gradosBrix;
  final double ph;
  final double acidezTotalGl;
  final String estadoSanitario;
  final bool autorizadoCosecha;
  final String? observaciones;
}
