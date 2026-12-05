class WeighingResult {
  const WeighingResult({
    required this.pesoBrutoKg,
    required this.taraAplicadaKg,
    required this.pesoNetoKg,
  });

  final double pesoBrutoKg;
  final double taraAplicadaKg;
  final double pesoNetoKg;
}

abstract final class WeighingCalculator {
  static WeighingResult compute({
    required String modoPesaje,
    required double inputPesoKg,
    required double taraReferenciaKg,
  }) {
    if (taraReferenciaKg < 0) {
      throw ArgumentError('La tara no puede ser negativa.');
    }
    if (inputPesoKg <= 0) {
      throw ArgumentError('El peso ingresado debe ser mayor a 0 kg.');
    }

    if (modoPesaje == 'BALANZA_TARADA_NETO') {
      final neto = double.parse(inputPesoKg.toStringAsFixed(3));
      final tara = double.parse(taraReferenciaKg.toStringAsFixed(3));
      final bruto = double.parse((neto + tara).toStringAsFixed(3));
      return WeighingResult(
        pesoBrutoKg: bruto,
        taraAplicadaKg: tara,
        pesoNetoKg: neto,
      );
    }

    if (modoPesaje == 'PESO_BRUTO_MENOS_TARA') {
      if (inputPesoKg <= taraReferenciaKg) {
        throw ArgumentError(
          'El peso bruto ($inputPesoKg kg) debe ser mayor a la tara ($taraReferenciaKg kg).',
        );
      }
      final bruto = double.parse(inputPesoKg.toStringAsFixed(3));
      final tara = double.parse(taraReferenciaKg.toStringAsFixed(3));
      final neto = double.parse((bruto - tara).toStringAsFixed(3));
      return WeighingResult(
        pesoBrutoKg: bruto,
        taraAplicadaKg: tara,
        pesoNetoKg: neto,
      );
    }

    throw ArgumentError('Modo de pesaje no soportado: $modoPesaje');
  }
}
