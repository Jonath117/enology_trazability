import 'package:enology_mobile/features/reception/domain/weighing_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('BALANZA_TARADA_NETO conserva peso neto ingresado y referencia de tara', () {
    final res = WeighingCalculator.compute(
      modoPesaje: 'BALANZA_TARADA_NETO',
      inputPesoKg: 15.70,
      taraReferenciaKg: 2.70,
    );

    expect(res.pesoNetoKg, equals(15.70));
    expect(res.taraAplicadaKg, equals(2.70));
    expect(res.pesoBrutoKg, equals(18.40));
  });

  test('PESO_BRUTO_MENOS_TARA resta tacho de 8 kg y rechaza bruto <= tara', () {
    final res = WeighingCalculator.compute(
      modoPesaje: 'PESO_BRUTO_MENOS_TARA',
      inputPesoKg: 30.20,
      taraReferenciaKg: 8.00,
    );

    expect(res.pesoBrutoKg, equals(30.20));
    expect(res.taraAplicadaKg, equals(8.00));
    expect(res.pesoNetoKg, equals(22.20));

    expect(
      () => WeighingCalculator.compute(
        modoPesaje: 'PESO_BRUTO_MENOS_TARA',
        inputPesoKg: 7.50,
        taraReferenciaKg: 8.00,
      ),
      throwsArgumentError,
    );
  });
}
