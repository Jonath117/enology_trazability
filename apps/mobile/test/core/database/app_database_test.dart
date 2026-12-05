import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull;
import 'package:drift/native.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final now = DateTime.utc(2026, 11, 26, 10, 0, 0);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> seedBaseCatalogs() async {
    await db
        .into(db.usuarios)
        .insert(
          UsuariosCompanion.insert(
            id: '11111111-1111-4111-8111-111111111111',
            createdAt: now,
            updatedAt: now,
            nombre: 'Elena',
            apellido: 'Vargas',
            correo: 'elena@uvairenda.bo',
            passwordHash: const Value(r'$2a$11$hashdemo'),
            rol: 'ENOLOGO_JEFE',
          ),
        );

    await db
        .into(db.proveedoresParcelas)
        .insert(
          ProveedoresParcelasCompanion.insert(
            id: '22222222-2222-4222-8222-222222222222',
            createdAt: now,
            updatedAt: now,
            nombreProveedor: 'Finca Altura Samaipata',
            codigoParcela: 'PAR-SAM-01',
            ubicacionVinedo: 'Samaipata 1750 msnm',
            variedadPrincipal: 'Tannat',
          ),
        );

    await db
        .into(db.parametrosFermentacion)
        .insert(
          ParametrosFermentacionCompanion.insert(
            id: '33333333-3333-4333-8333-333333333333',
            createdAt: now,
            updatedAt: now,
            nombrePerfil: 'Tinto Crianza Altura',
            estiloVino: 'TINTO_CRIANZA',
            tempMinC: 22.0,
            tempMaxC: 28.0,
            deltaDensidadMinDiaria: 4.0,
            frecuenciaMedicionHoras: 8,
          ),
        );

    await db
        .into(db.recipientes)
        .insert(
          RecipientesCompanion.insert(
            id: '44444444-4444-4444-8444-444444444444',
            createdAt: now,
            updatedAt: now,
            codigoRecipiente: 'TQ-INOX-01',
            tipo: 'TANQUE_ACERO',
            materialRoble: 'ACERO_INOX',
            capacidadLitros: 5000.0,
          ),
        );

    await db
        .into(db.recipientes)
        .insert(
          RecipientesCompanion.insert(
            id: '44444444-4444-4444-8444-444444444445',
            createdAt: now,
            updatedAt: now,
            codigoRecipiente: 'BAR-RF-01',
            tipo: 'GRUPO_BARRICAS',
            materialRoble: 'ROBLE_FRANCES',
            cantidadUnidades: const Value(8),
            capacidadLitros: 1800.0,
          ),
        );
  }

  test(
    'esquema local contiene exactamente las 16 tablas esperadas y excluye tablas server-only',
    () async {
      final rows = await db
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' ORDER BY name",
          )
          .get();

      final tableNames = rows.map((r) => r.read<String>('name')).toSet();

      const expectedTables = <String>{
        'alertas_operativas',
        'insumos_catalogo',
        'lotes_insumo',
        'lotes_vino',
        'mediciones_fermentacion',
        'movimientos_inventario',
        'muestreos_madurez',
        'ordenes_embotellado',
        'parametros_fermentacion',
        'pesadas_recepcion',
        'proveedores_parcelas',
        'recepciones_uva',
        'recipientes',
        'sync_outbox',
        'trasiegos_movimientos',
        'usuarios',
      };

      expect(tableNames, equals(expectedTables));
      expect(tableNames.length, equals(16));
      expect(tableNames.contains('dispositivos_autorizados'), isFalse);
      expect(tableNames.contains('sesiones'), isFalse);
    },
  );

  test(
    'PRAGMA foreign_keys esta habilitado y rechaza referencias invalidas',
    () async {
      final pragma = await db.customSelect('PRAGMA foreign_keys;').getSingle();
      expect(pragma.read<int>('foreign_keys'), equals(1));

      await expectLater(
        () => db
            .into(db.muestreosMadurez)
            .insert(
              MuestreosMadurezCompanion.insert(
                id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
                createdAt: now,
                updatedAt: now,
                proveedorParcelaId: '00000000-0000-4000-8000-000000000000',
                usuarioId: '11111111-1111-4111-8111-111111111111',
                fechaMuestreo: now,
                variedadUva: 'Tannat',
                gradosBrix: 23.5,
                ph: 3.45,
                acidezTotalGl: 6.2,
                estadoSanitario: 'Sano',
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    },
  );

  test(
    'constraints fisicoquimicos OIV e IBNORCA bloquean valores fuera de rango',
    () async {
      await seedBaseCatalogs();

      // Brix fuera de [5.0, 35.0]
      await expectLater(
        () => db
            .into(db.muestreosMadurez)
            .insert(
              MuestreosMadurezCompanion.insert(
                id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaa01',
                createdAt: now,
                updatedAt: now,
                proveedorParcelaId: '22222222-2222-4222-8222-222222222222',
                usuarioId: '11111111-1111-4111-8111-111111111111',
                fechaMuestreo: now,
                variedadUva: 'Tannat',
                gradosBrix: 42.0,
                ph: 3.5,
                acidezTotalGl: 6.1,
                estadoSanitario: 'Sano',
              ),
            ),
        throwsA(isA<SqliteException>()),
      );

      // Perfil termico invalido: temp_min_c >= temp_max_c
      await expectLater(
        () => db
            .into(db.parametrosFermentacion)
            .insert(
              ParametrosFermentacionCompanion.insert(
                id: '33333333-3333-4333-8333-333333333399',
                createdAt: now,
                updatedAt: now,
                nombrePerfil: 'Perfil Invalido',
                estiloVino: 'BLANCO',
                tempMinC: 18.0,
                tempMaxC: 18.0,
                deltaDensidadMinDiaria: 3.0,
                frecuenciaMedicionHoras: 12,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );

      await db
          .into(db.lotesVino)
          .insert(
            LotesVinoCompanion.insert(
              id: '55555555-5555-4555-8555-555555555555',
              createdAt: now,
              updatedAt: now,
              parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
              recipienteActualId: const Value('44444444-4444-4444-8444-444444444444'),
              codigoLote: 'LOT-2026-TAN-01',
              anioCampana: 2026,
              variedadUva: 'Tannat',
              etapaActual: 'EMBOTELLADO',
              volumenActualLitros: 1500.0,
              fechaInicio: now,
            ),
          );

      // SO2 libre mayor a SO2 total en orden de embotellado
      await expectLater(
        () => db
            .into(db.ordenesEmbotellado)
            .insert(
              OrdenesEmbotelladoCompanion.insert(
                id: '66666666-6666-4666-8666-666666666666',
                createdAt: now,
                updatedAt: now,
                loteVinoId: '55555555-5555-4555-8555-555555555555',
                usuarioId: '11111111-1111-4111-8111-111111111111',
                codigoLoteEmbotellado: 'EMB-2026-01',
                fechaEmbotellado: now,
                volumenEnvasadoLitros: 750.0,
                botellasProducidas: 1000,
                gradoAlcoholicoFinal: 13.8,
                phFinal: 3.55,
                acidezTotalFinalGl: 5.4,
                acidezVolatilFinalGl: 0.45,
                azucarResidualFinalGl: 1.8,
                so2LibreFinalMgl: 45.0,
                so2TotalFinalMgl: 30.0,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );

      // Movimiento de inventario con delta cero rechazado
      await db
          .into(db.insumosCatalogo)
          .insert(
            InsumosCatalogoCompanion.insert(
              id: '77777777-7777-4777-8777-777777777777',
              createdAt: now,
              updatedAt: now,
              nombreInsumo: 'Metabisulfito de Potasio',
              categoria: 'ADITIVO_QUIMICO',
              unidadBase: 'G',
            ),
          );

      await db
          .into(db.lotesInsumo)
          .insert(
            LotesInsumoCompanion.insert(
              id: '88888888-8888-4888-8888-888888888888',
              createdAt: now,
              updatedAt: now,
              insumoCatalogoId: '77777777-7777-4777-8777-777777777777',
              codigoLoteProveedor: 'PROV-K2S2O5-01',
              fechaIngreso: now,
              cantidadInicial: 1000.0,
              cantidadDisponible: 1000.0,
            ),
          );

      await expectLater(
        () => db
            .into(db.movimientosInventario)
            .insert(
              MovimientosInventarioCompanion.insert(
                id: '99999999-9999-4999-8999-999999999999',
                createdAt: now,
                updatedAt: now,
                loteInsumoId: '88888888-8888-4888-8888-888888888888',
                loteVinoId: const Value('55555555-5555-4555-8555-555555555555'),
                usuarioId: '11111111-1111-4111-8111-111111111111',
                fechaMovimiento: now,
                tipoMovimiento: 'SALIDA_DOSIFICACION',
                cantidadDelta: 0.0,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    },
  );

  test(
    'inventario offline FEFO permite saldo negativo transitorio con pendiente_conciliacion',
    () async {
      await seedBaseCatalogs();

      const insumoId = '77777777-7777-4777-8777-777777777701';
      const loteInsumoId = '88888888-8888-4888-8888-888888888801';
      const loteVinoId = '55555555-5555-4555-8555-555555555501';

      await db
          .into(db.lotesVino)
          .insert(
            LotesVinoCompanion.insert(
              id: loteVinoId,
              createdAt: now,
              updatedAt: now,
              parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
              recipienteActualId: const Value('44444444-4444-4444-8444-444444444444'),
              codigoLote: 'LOT-2026-MAL-01',
              anioCampana: 2026,
              variedadUva: 'Malbec',
              etapaActual: 'FERMENTACION',
              volumenActualLitros: 2000.0,
              fechaInicio: now,
            ),
          );

      await db
          .into(db.insumosCatalogo)
          .insert(
            InsumosCatalogoCompanion.insert(
              id: insumoId,
              createdAt: now,
              updatedAt: now,
              nombreInsumo: 'Levadura Seleccionada EC1118',
              categoria: 'ADITIVO_QUIMICO',
              unidadBase: 'G',
              saldoActualCalculado: const Value(-50.0),
            ),
          );

      await db
          .into(db.lotesInsumo)
          .insert(
            LotesInsumoCompanion.insert(
              id: loteInsumoId,
              createdAt: now,
              updatedAt: now,
              insumoCatalogoId: insumoId,
              codigoLoteProveedor: 'EC1118-LOT-A',
              fechaIngreso: now,
              fechaVencimiento: Value(now.add(const Duration(days: 60))),
              cantidadInicial: 500.0,
              cantidadDisponible: -50.0,
            ),
          );

      await db
          .into(db.movimientosInventario)
          .insert(
            MovimientosInventarioCompanion.insert(
              id: '99999999-9999-4999-8999-999999999901',
              createdAt: now,
              updatedAt: now,
              loteInsumoId: loteInsumoId,
              loteVinoId: const Value(loteVinoId),
              usuarioId: '11111111-1111-4111-8111-111111111111',
              fechaMovimiento: now,
              tipoMovimiento: 'SALIDA_DOSIFICACION',
              etapaAplicacion: const Value('FERMENTACION'),
              cantidadDelta: -550.0,
              pendienteConciliacion: const Value(true),
              motivoObservacion: const Value(
                'Dosificacion offline con stock pendiente de ingreso en sistema',
              ),
            ),
          );

      final lote = await (db.select(
        db.lotesInsumo,
      )..where((t) => t.id.equals(loteInsumoId))).getSingle();
      final mov = await (db.select(
        db.movimientosInventario,
      )..where((t) => t.loteInsumoId.equals(loteInsumoId))).getSingle();

      expect(lote.cantidadDisponible, equals(-50.0));
      expect(mov.pendienteConciliacion, isTrue);
      expect(mov.cantidadDelta, equals(-550.0));
    },
  );

  test(
    'transaccion atomica persiste entidad PENDING junto con entrada en sync_outbox',
    () async {
      await seedBaseCatalogs();

      const medicionId = 'abababab-abab-4bab-8bab-abababababab';
      const loteVinoId = '55555555-5555-4555-8555-555555555502';

      await db
          .into(db.lotesVino)
          .insert(
            LotesVinoCompanion.insert(
              id: loteVinoId,
              createdAt: now,
              updatedAt: now,
              parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
              recipienteActualId: const Value('44444444-4444-4444-8444-444444444444'),
              codigoLote: 'LOT-2026-SYR-01',
              anioCampana: 2026,
              variedadUva: 'Syrah',
              etapaActual: 'FERMENTACION',
              volumenActualLitros: 3200.0,
              fechaInicio: now,
            ),
          );

      await db.transaction(() async {
        await db
            .into(db.medicionesFermentacion)
            .insert(
              MedicionesFermentacionCompanion.insert(
                id: medicionId,
                createdAt: now,
                updatedAt: now,
                loteVinoId: loteVinoId,
                usuarioId: '11111111-1111-4111-8111-111111111111',
                fechaMedicion: now,
                temperaturaC: 25.4,
                densidadGl: 1042.0,
                frioActivado: const Value(true),
              ),
            );

        await db
            .into(db.syncOutbox)
            .insert(
              SyncOutboxCompanion.insert(
                id: 'cdcdcdcd-cdcd-4dcd-8dcd-cdcdcdcdcdcd',
                entidadNombre: 'mediciones_fermentacion',
                entidadId: medicionId,
                operacion: 'CREATE',
                payloadJson: jsonEncode({
                  'id': medicionId,
                  'lote_vino_id': loteVinoId,
                  'temperatura_c': 25.4,
                  'densidad_gl': 1042.0,
                }),
                createdAt: now,
              ),
            );
      });

      final medicion = await (db.select(
        db.medicionesFermentacion,
      )..where((t) => t.id.equals(medicionId))).getSingle();
      final outbox = await (db.select(
        db.syncOutbox,
      )..where((t) => t.entidadId.equals(medicionId))).getSingle();

      expect(medicion.syncStatus, equals('PENDING'));
      expect(outbox.estado, equals('PENDING'));
      expect(outbox.entidadNombre, equals('mediciones_fermentacion'));
    },
  );

  test(
    'trazabilidad inversa WITH RECURSIVE reconstruye arbol de cortes y ensamblajes',
    () async {
      await seedBaseCatalogs();

      const loteTannat = '55555555-5555-4555-8555-555555555511';
      const loteMalbec = '55555555-5555-4555-8555-555555555512';
      const loteEnsamblaje = '55555555-5555-4555-8555-555555555513';

      for (final item in [
        (loteTannat, 'LOT-TAN-01', 'Tannat'),
        (loteMalbec, 'LOT-MAL-01', 'Malbec'),
        (loteEnsamblaje, 'LOT-TRI-01', 'Corte Trivarietal'),
      ]) {
        await db
            .into(db.lotesVino)
            .insert(
              LotesVinoCompanion.insert(
                id: item.$1,
                createdAt: now,
                updatedAt: now,
                parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
                recipienteActualId: const Value('44444444-4444-4444-8444-444444444445'),
                codigoLote: item.$2,
                anioCampana: 2026,
                variedadUva: item.$3,
                etapaActual: 'CRIANZA',
                volumenActualLitros: 1000.0,
                fechaInicio: now,
              ),
            );
      }

      await db
          .into(db.trasiegosMovimientos)
          .insert(
            TrasiegosMovimientosCompanion.insert(
              id: 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeee01',
              createdAt: now,
              updatedAt: now,
              loteVinoOrigenId: loteTannat,
              loteVinoDestinoId: const Value(loteEnsamblaje),
              recipienteOrigenId: '44444444-4444-4444-8444-444444444444',
              recipienteDestinoId: '44444444-4444-4444-8444-444444444445',
              usuarioId: '11111111-1111-4111-8111-111111111111',
              tipoOperacion: 'CORTE_ENSAMBLAJE',
              fechaMovimiento: now,
              volumenTrasegadoLitros: 200.0,
              porcentajeCorte: const Value(20.0),
              motivoOperacion: 'Ensamblaje 20% Tannat',
            ),
          );

      await db
          .into(db.trasiegosMovimientos)
          .insert(
            TrasiegosMovimientosCompanion.insert(
              id: 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeee02',
              createdAt: now,
              updatedAt: now,
              loteVinoOrigenId: loteMalbec,
              loteVinoDestinoId: const Value(loteEnsamblaje),
              recipienteOrigenId: '44444444-4444-4444-8444-444444444444',
              recipienteDestinoId: '44444444-4444-4444-8444-444444444445',
              usuarioId: '11111111-1111-4111-8111-111111111111',
              tipoOperacion: 'CORTE_ENSAMBLAJE',
              fechaMovimiento: now,
              volumenTrasegadoLitros: 800.0,
              porcentajeCorte: const Value(80.0),
              motivoOperacion: 'Ensamblaje 80% Malbec',
            ),
          );

      final lineageRows = await db.customSelect(
        '''
        WITH RECURSIVE genealogia(lote_id, profundidad) AS (
          SELECT ?, 0
          UNION ALL
          SELECT t.lote_vino_origen_id, g.profundidad + 1
          FROM trasiegos_movimientos t
          INNER JOIN genealogia g ON t.lote_vino_destino_id = g.lote_id
          WHERE t.is_deleted = 0
        )
        SELECT DISTINCT lote_id, profundidad
        FROM genealogia
        ORDER BY profundidad ASC, lote_id ASC
        ''',
        variables: [Variable.withString(loteEnsamblaje)],
      ).get();

      final origenIds = lineageRows.map((r) => r.read<String>('lote_id')).toSet();
      expect(
        origenIds,
        equals({loteEnsamblaje, loteTannat, loteMalbec}),
      );
    },
  );

  test(
    'reglas alineadas: alertas XOR, recepcion abierta con brix/ph nulos y lote sin recipiente',
    () async {
      await seedBaseCatalogs();

      // Lote permite recipiente_actual_id nulo y mismo codigo_lote en distinta campana
      await db.into(db.lotesVino).insert(
        LotesVinoCompanion.insert(
          id: '55555555-5555-4555-8555-555555555591',
          createdAt: now,
          updatedAt: now,
          parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
          codigoLote: '1Sy26',
          anioCampana: 2026,
          variedadUva: 'Syrah',
          etapaActual: 'EMBOTELLADO',
          volumenActualLitros: 0.0,
          fechaInicio: now,
        ),
      );
      await db.into(db.lotesVino).insert(
        LotesVinoCompanion.insert(
          id: '55555555-5555-4555-8555-555555555592',
          createdAt: now,
          updatedAt: now,
          parametroFermentacionId: '33333333-3333-4333-8333-333333333333',
          codigoLote: '1Sy26',
          anioCampana: 2027,
          variedadUva: 'Syrah',
          etapaActual: 'FERMENTACION',
          volumenActualLitros: 1200.0,
          fechaInicio: now,
        ),
      );

      // Recepcion EN_PESAJE permite brix/ph nulos; CERRADA exige ambos
      await db.into(db.recepcionesUva).insert(
        RecepcionesUvaCompanion.insert(
          id: '66666666-6666-4666-8666-666666666601',
          createdAt: now,
          updatedAt: now,
          proveedorParcelaId: '22222222-2222-4222-8222-222222222222',
          usuarioId: '11111111-1111-4111-8111-111111111111',
          fechaRecepcion: now,
          variedadUva: 'Syrah',
          modoPesaje: 'BALANZA_TARADA_NETO',
          tipoContenedor: 'CAJA_ESTANDAR',
        ),
      );

      await expectLater(
        () => db.into(db.recepcionesUva).insert(
          RecepcionesUvaCompanion.insert(
            id: '66666666-6666-4666-8666-666666666602',
            createdAt: now,
            updatedAt: now,
            proveedorParcelaId: '22222222-2222-4222-8222-222222222222',
            usuarioId: '11111111-1111-4111-8111-111111111111',
            fechaRecepcion: now,
            variedadUva: 'Syrah',
            modoPesaje: 'BALANZA_TARADA_NETO',
            tipoContenedor: 'CAJA_ESTANDAR',
            estado: const Value('CERRADA'),
          ),
        ),
        throwsA(isA<SqliteException>()),
      );

      // AlertaOperativa rechaza cuando ambos origenes estan poblados (XOR estricto)
      await db.into(db.medicionesFermentacion).insert(
        MedicionesFermentacionCompanion.insert(
          id: '77777777-7777-4777-8777-777777777791',
          createdAt: now,
          updatedAt: now,
          loteVinoId: '55555555-5555-4555-8555-555555555592',
          usuarioId: '11111111-1111-4111-8111-111111111111',
          fechaMedicion: now,
          temperaturaC: 31.0,
          densidadGl: 1050.0,
        ),
      );
      await db.into(db.insumosCatalogo).insert(
        InsumosCatalogoCompanion.insert(
          id: '88888888-8888-4888-8888-888888888891',
          createdAt: now,
          updatedAt: now,
          nombreInsumo: 'SO2 Liquido',
          categoria: 'ADITIVO_QUIMICO',
          unidadBase: 'ML',
        ),
      );
      await db.into(db.lotesInsumo).insert(
        LotesInsumoCompanion.insert(
          id: '99999999-9999-4999-8999-999999999991',
          createdAt: now,
          updatedAt: now,
          insumoCatalogoId: '88888888-8888-4888-8888-888888888891',
          codigoLoteProveedor: 'SO2-01',
          fechaIngreso: now,
          cantidadInicial: 500.0,
          cantidadDisponible: 500.0,
        ),
      );

      await expectLater(
        () => db.into(db.alertasOperativas).insert(
          AlertasOperativasCompanion.insert(
            id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaa99',
            createdAt: now,
            updatedAt: now,
            medicionFermentacionId: const Value('77777777-7777-4777-8777-777777777791'),
            loteInsumoId: const Value('99999999-9999-4999-8999-999999999991'),
            tipoAlerta: 'TEMPERATURA_ALTA',
            severidad: 'CRITICA',
            mensaje: 'Invalida XOR',
            accionSugerida: 'Ninguna',
            fechaGeneracion: now,
          ),
        ),
        throwsA(isA<SqliteException>()),
      );
    },
  );
}
