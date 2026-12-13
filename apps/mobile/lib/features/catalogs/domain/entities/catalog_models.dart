class VesselItem {
  const VesselItem({
    required this.id,
    required this.codigoRecipiente,
    required this.tipo,
    required this.materialRoble,
    required this.cantidadUnidades,
    required this.capacidadLitros,
    required this.volumenOcupadoLitros,
    required this.estado,
  });

  final String id;
  final String codigoRecipiente;
  final String tipo;
  final String materialRoble;
  final int cantidadUnidades;
  final double capacidadLitros;
  final double volumenOcupadoLitros;
  final String estado;
}

class FermentationProfileItem {
  const FermentationProfileItem({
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

class ManagedUserItem {
  const ManagedUserItem({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.correo,
    required this.rol,
    required this.estado,
  });

  final String id;
  final String nombre;
  final String apellido;
  final String correo;
  final String rol;
  final String estado;
}

class ParcelaCatalogItem {
  const ParcelaCatalogItem({
    required this.id,
    required this.nombreProveedor,
    required this.codigoParcela,
    required this.ubicacionVinedo,
    required this.variedadPrincipal,
  });

  final String id;
  final String nombreProveedor;
  final String codigoParcela;
  final String ubicacionVinedo;
  final String variedadPrincipal;
}
