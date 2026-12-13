import 'package:enology_mobile/features/reception/domain/maturity_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MaturityValidator acepta rangos OIV validos y bloquea fuera de rango', () {
    expect(
      MaturityValidator.validate(
        brix: 23.8,
        ph: 3.45,
        acidezTotalGl: 6.1,
        estadoSanitario: 'Óptimo',
      ),
      isNull,
    );

    expect(
      MaturityValidator.validate(
        brix: 36.0,
        ph: 3.45,
        acidezTotalGl: 6.1,
        estadoSanitario: 'Óptimo',
      ),
      isNotNull,
    );

    expect(
      MaturityValidator.validate(
        brix: 23.8,
        ph: 1.9,
        acidezTotalGl: 6.1,
        estadoSanitario: 'Óptimo',
      ),
      isNotNull,
    );

    expect(
      MaturityValidator.validate(
        brix: 23.8,
        ph: 3.45,
        acidezTotalGl: 0,
        estadoSanitario: 'Óptimo',
      ),
      isNotNull,
    );

    expect(
      MaturityValidator.validate(
        brix: 23.8,
        ph: 3.45,
        acidezTotalGl: 6.1,
        estadoSanitario: '   ',
      ),
      isNotNull,
    );
  });
}
