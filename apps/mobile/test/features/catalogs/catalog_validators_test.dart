import 'package:enology_mobile/features/catalogs/domain/catalog_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('validateVessel acepta tanque/barrica validos y rechaza fuera de rango', () {
    expect(
      CatalogValidators.validateVessel(
        codigo: 'TQ-INOX-05',
        tipo: 'TANQUE_ACERO',
        materialRoble: 'ACERO_INOX',
        cantidadUnidades: 1,
        capacidadLitros: 5000,
      ),
      isNull,
    );

    expect(
      CatalogValidators.validateVessel(
        codigo: 'CUB-01',
        tipo: 'CUBA_HORMIGON',
        materialRoble: 'ROBLE_MIXTO',
        cantidadUnidades: 2,
        capacidadLitros: 3000,
        volumenOcupadoLitros: 1200,
      ),
      isNull,
    );

    expect(
      CatalogValidators.validateVessel(
        codigo: '',
        tipo: 'TANQUE_ACERO',
        materialRoble: 'ACERO_INOX',
        cantidadUnidades: 1,
        capacidadLitros: 500,
      ),
      isNotNull,
    );
    expect(
      CatalogValidators.validateVessel(
        codigo: 'X',
        tipo: 'ENVASE_PLASTICO',
        materialRoble: 'ACERO_INOX',
        cantidadUnidades: 1,
        capacidadLitros: 500,
      ),
      isNotNull,
    );
    expect(
      CatalogValidators.validateVessel(
        codigo: 'X',
        tipo: 'TANQUE_ACERO',
        materialRoble: 'ACERO_INOX',
        cantidadUnidades: 0,
        capacidadLitros: 500,
      ),
      isNotNull,
    );
    expect(
      CatalogValidators.validateVessel(
        codigo: 'X',
        tipo: 'TANQUE_ACERO',
        materialRoble: 'ACERO_INOX',
        cantidadUnidades: 1,
        capacidadLitros: 500,
        volumenOcupadoLitros: 600,
      ),
      isNotNull,
    );
  });

  test('validateFermentationProfile aplica limites 0..45 C y frecuencia 1..24h', () {
    expect(
      CatalogValidators.validateFermentationProfile(
        nombrePerfil: 'Tinto Altura',
        estiloVino: 'TINTO_CRIANZA',
        tempMinC: 20,
        tempMaxC: 28,
        deltaDensidadMinDiaria: 4.0,
        frecuenciaMedicionHoras: 8,
      ),
      isNull,
    );

    expect(
      CatalogValidators.validateFermentationProfile(
        nombrePerfil: 'Invalido Temp',
        estiloVino: 'BLANCO',
        tempMinC: 25,
        tempMaxC: 25,
        deltaDensidadMinDiaria: 3.0,
        frecuenciaMedicionHoras: 8,
      ),
      isNotNull,
    );

    expect(
      CatalogValidators.validateFermentationProfile(
        nombrePerfil: 'Invalido Freq',
        estiloVino: 'BLANCO',
        tempMinC: 14,
        tempMaxC: 18,
        deltaDensidadMinDiaria: 3.0,
        frecuenciaMedicionHoras: 25,
      ),
      isNotNull,
    );
  });

  test('validateNewUser valida correo, password >= 8 y rol', () {
    expect(
      CatalogValidators.validateNewUser(
        nombre: 'Lucía',
        apellido: 'Gómez',
        correo: 'lucia@uvairenda.bo',
        password: 'Password123',
        rol: 'OPERARIO',
      ),
      isNull,
    );

    expect(
      CatalogValidators.validateNewUser(
        nombre: 'Lucía',
        apellido: 'Gómez',
        correo: 'sin-arroba',
        password: '123',
        rol: 'ADMIN',
      ),
      isNotNull,
    );
  });

  test('validateParcela valida proveedor, codigo, ubicacion y variedad', () {
    expect(
      CatalogValidators.validateParcela(
        nombreProveedor: 'Viñedo El Fuerte',
        codigoParcela: 'PAR-SAM-03',
        ubicacionVinedo: 'Samaipata - Sector Norte',
        variedadPrincipal: 'Syrah',
      ),
      isNull,
    );

    expect(
      CatalogValidators.validateParcela(
        nombreProveedor: '   ',
        codigoParcela: 'PAR-01',
        ubicacionVinedo: 'Samaipata',
        variedadPrincipal: 'Tannat',
      ),
      isNotNull,
    );

    expect(
      CatalogValidators.validateParcela(
        nombreProveedor: 'Viñedo',
        codigoParcela: '',
        ubicacionVinedo: 'Samaipata',
        variedadPrincipal: 'Tannat',
      ),
      isNotNull,
    );
  });
}
