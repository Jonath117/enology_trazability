import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

const uuidGenerator = Uuid();

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final pendingOutboxCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final query = db.select(db.syncOutbox)
    ..where((t) => t.estado.equals('PENDING'));
  return query.watch().map((rows) => rows.length);
});

final demoSeedServiceProvider = Provider<DemoSeedService>((ref) {
  return DemoSeedService(ref.watch(appDatabaseProvider));
});

/// Encola un delta transaccional en sync_outbox dentro de la misma transaccion WAL.
Future<void> enqueueOutbox(
  AppDatabase db, {
  required String entidadNombre,
  required String entidadId,
  required String operacion,
  required Map<String, Object?> payload,
}) async {
  await db
      .into(db.syncOutbox)
      .insert(
        SyncOutboxCompanion.insert(
          id: uuidGenerator.v4(),
          entidadNombre: entidadNombre,
          entidadId: entidadId,
          operacion: operacion,
          payloadJson: jsonEncode(payload),
          createdAt: DateTime.now().toUtc(),
        ),
      );
}

/// Precarga datos representativos de Bodega Uvairenda si la base local esta vacia.
class DemoSeedService {
  DemoSeedService(this._db);

  final AppDatabase _db;

  static const enologoId = '11111111-1111-4111-8111-111111111111';
  static const operarioId = '11111111-1111-4111-8111-111111111112';
  static const parcelaTannatId = '22222222-2222-4222-8222-222222222201';
  static const parcelaSyrahId = '22222222-2222-4222-8222-222222222202';
  static const perfilTintoId = '33333333-3333-4333-8333-333333333301';
  static const perfilBlancoId = '33333333-3333-4333-8333-333333333302';
  static const tanque1Id = '44444444-4444-4444-8444-444444444401';
  static const tanque2Id = '44444444-4444-4444-8444-444444444402';
  static const barricasId = '44444444-4444-4444-8444-444444444403';
  static const loteSyrahId = '55555555-5555-4555-8555-555555555501';

  Future<void> seedIfEmpty() async {
    final existingUsers = await (_db.select(_db.usuarios)..limit(1)).get();
    if (existingUsers.isNotEmpty) return;

    final now = DateTime.now().toUtc();
    final day1 = now.subtract(const Duration(days: 4));
    final day2 = now.subtract(const Duration(days: 3));
    final day3 = now.subtract(const Duration(days: 2));
    final day4 = now.subtract(const Duration(days: 1));
    final day5 = now.subtract(const Duration(hours: 6));

    await _db.transaction(() async {
      await _db.into(_db.usuarios).insert(
        UsuariosCompanion.insert(
          id: enologoId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombre: 'Elena',
          apellido: 'Vargas',
          correo: 'enologo@uvairenda.bo',
          rol: 'ENOLOGO_JEFE',
          requiereCambioPassword: const Value(false),
        ),
      );
      await _db.into(_db.usuarios).insert(
        UsuariosCompanion.insert(
          id: operarioId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombre: 'Carlos',
          apellido: 'Méndez',
          correo: 'operario@uvairenda.bo',
          rol: 'OPERARIO',
          requiereCambioPassword: const Value(false),
        ),
      );

      await _db.into(_db.proveedoresParcelas).insert(
        ProveedoresParcelasCompanion.insert(
          id: parcelaTannatId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombreProveedor: 'Finca Altura Samaipata',
          codigoParcela: 'PAR-SAM-01',
          ubicacionVinedo: 'Samaipata 1750 msnm',
          variedadPrincipal: 'Tannat',
        ),
      );
      await _db.into(_db.proveedoresParcelas).insert(
        ProveedoresParcelasCompanion.insert(
          id: parcelaSyrahId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombreProveedor: 'Viñedo El Fuerte',
          codigoParcela: 'PAR-SAM-02',
          ubicacionVinedo: 'Samaipata 1820 msnm',
          variedadPrincipal: 'Syrah',
        ),
      );

      await _db.into(_db.muestreosMadurez).insert(
        MuestreosMadurezCompanion.insert(
          id: 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaa001',
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          proveedorParcelaId: parcelaTannatId,
          usuarioId: enologoId,
          fechaMuestreo: day1,
          variedadUva: 'Tannat',
          gradosBrix: 23.8,
          ph: 3.45,
          acidezTotalGl: 6.1,
          estadoSanitario: 'Óptimo — Sin botritis',
          autorizadoCosecha: const Value(true),
          observaciones: const Value('Madurez fenólica completa en parcela alta'),
        ),
      );

      await _db.into(_db.parametrosFermentacion).insert(
        ParametrosFermentacionCompanion.insert(
          id: perfilTintoId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombrePerfil: 'Tinto Crianza Altura',
          estiloVino: 'TINTO_CRIANZA',
          tempMinC: 22.0,
          tempMaxC: 28.0,
          deltaDensidadMinDiaria: 4.0,
          frecuenciaMedicionHoras: 8,
        ),
      );
      await _db.into(_db.parametrosFermentacion).insert(
        ParametrosFermentacionCompanion.insert(
          id: perfilBlancoId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          nombrePerfil: 'Blanco Aromático',
          estiloVino: 'BLANCO',
          tempMinC: 14.0,
          tempMaxC: 18.0,
          deltaDensidadMinDiaria: 3.5,
          frecuenciaMedicionHoras: 8,
        ),
      );

      await _db.into(_db.recipientes).insert(
        RecipientesCompanion.insert(
          id: tanque1Id,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          codigoRecipiente: 'TQ-INOX-01',
          tipo: 'TANQUE_ACERO',
          materialRoble: 'ACERO_INOX',
          capacidadLitros: 5000.0,
          volumenOcupadoLitros: const Value(3200.0),
          estado: const Value('OCUPADO'),
        ),
      );
      await _db.into(_db.recipientes).insert(
        RecipientesCompanion.insert(
          id: tanque2Id,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          codigoRecipiente: 'TQ-INOX-02',
          tipo: 'TANQUE_ACERO',
          materialRoble: 'ACERO_INOX',
          capacidadLitros: 5000.0,
        ),
      );
      await _db.into(_db.recipientes).insert(
        RecipientesCompanion.insert(
          id: barricasId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          codigoRecipiente: 'BAR-RF-01',
          tipo: 'GRUPO_BARRICAS',
          materialRoble: 'ROBLE_FRANCES',
          cantidadUnidades: const Value(8),
          capacidadLitros: 1800.0,
        ),
      );

      await _db.into(_db.lotesVino).insert(
        LotesVinoCompanion.insert(
          id: loteSyrahId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          parametroFermentacionId: perfilTintoId,
          recipienteActualId: const Value(tanque1Id),
          codigoLote: '1Sy26',
          anioCampana: 2026,
          variedadUva: 'Syrah',
          etapaActual: 'FERMENTACION',
          rendimientoMostoLitros: const Value(3200.0),
          volumenActualLitros: 3200.0,
          fechaInicio: day1,
        ),
      );

      const recepcionId = '66666666-6666-4666-8666-666666666601';
      await _db.into(_db.recepcionesUva).insert(
        RecepcionesUvaCompanion.insert(
          id: recepcionId,
          syncStatus: const Value('SYNCED'),
          createdAt: day1,
          updatedAt: day1,
          proveedorParcelaId: parcelaSyrahId,
          loteVinoId: const Value(loteSyrahId),
          usuarioId: enologoId,
          fechaRecepcion: day1,
          variedadUva: 'Syrah',
          modoPesaje: 'BALANZA_TARADA_NETO',
          tipoContenedor: 'CAJA_ESTANDAR',
          taraReferenciaContenedorKg: const Value(2.70),
          cantidadUnidadesTotales: const Value(6),
          pesoBrutoTotalKg: const Value(98.10),
          taraTotalKg: const Value(8.10),
          pesoNetoTotalKg: const Value(90.00),
          brixIngreso: const Value(24.2),
          phIngreso: const Value(3.52),
          acidezIngresoGl: const Value(5.8),
          estadoSanitario: const Value('Óptimo — Vendimia manual'),
          estado: const Value('CERRADA'),
        ),
      );

      final pesadas = [
        ('77777777-7777-4777-8777-777777777701', 1, 32.70, 2.70, 30.00),
        ('77777777-7777-4777-8777-777777777702', 2, 33.40, 2.70, 30.70),
        ('77777777-7777-4777-8777-777777777703', 3, 32.00, 2.70, 29.30),
      ];
      for (final p in pesadas) {
        await _db.into(_db.pesadasRecepcion).insert(
          PesadasRecepcionCompanion.insert(
            id: p.$1,
            syncStatus: const Value('SYNCED'),
            createdAt: day1,
            updatedAt: day1,
            recepcionUvaId: recepcionId,
            numeroPesada: p.$2,
            unidadesEnPesada: 2,
            pesoBrutoKg: p.$3,
            taraAplicadaKg: Value(p.$4),
            pesoNetoKg: p.$5,
            fechaPesada: day1,
          ),
        );
      }

      final lecturas = [
        ('88888888-8888-4888-8888-888888888801', day1, 22.5, 1095.0, false, 'Inicio de fermentación'),
        ('88888888-8888-4888-8888-888888888802', day2, 25.0, 1078.0, false, 'Arranque vigoroso'),
        ('88888888-8888-4888-8888-888888888803', day3, 27.2, 1058.0, false, 'Control vespertino'),
        ('88888888-8888-4888-8888-888888888804', day4, 29.4, 1041.0, true, 'Pico térmico, se activa frío'),
        ('88888888-8888-4888-8888-888888888805', day5, 28.8, 1039.0, true, 'Densidad desacelerando'),
      ];
      for (final m in lecturas) {
        await _db.into(_db.medicionesFermentacion).insert(
          MedicionesFermentacionCompanion.insert(
            id: m.$1,
            syncStatus: const Value('SYNCED'),
            createdAt: m.$2,
            updatedAt: m.$2,
            loteVinoId: loteSyrahId,
            usuarioId: enologoId,
            fechaMedicion: m.$2,
            temperaturaC: m.$3,
            densidadGl: m.$4,
            frioActivado: Value(m.$5),
            observaciones: Value(m.$6),
          ),
        );
      }

      await _db.into(_db.alertasOperativas).insert(
        AlertasOperativasCompanion.insert(
          id: '99999999-9999-4999-8999-999999999901',
          syncStatus: const Value('SYNCED'),
          createdAt: day4,
          updatedAt: day4,
          medicionFermentacionId: const Value('88888888-8888-4888-8888-888888888804'),
          tipoAlerta: 'TEMPERATURA_ALTA',
          severidad: 'CRITICA',
          mensaje: 'Lote 1Sy26 superó 28.0 °C (29.4 °C). Riesgo de estrés de levaduras.',
          accionSugerida: 'Mantener camisa de frío activa y evaluar remontado.',
          fechaGeneracion: day4,
        ),
      );
    });
  }
}
