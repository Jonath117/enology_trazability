import 'package:drift/drift.dart';
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/reception/domain/entities/reception_models.dart';
import 'package:enology_mobile/features/reception/domain/repositories/reception_repository.dart';
import 'package:enology_mobile/features/reception/domain/weighing_calculator.dart';

class ReceptionRepositoryImpl implements ReceptionRepository {
  ReceptionRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<GrapeReception>> watchReceptions() {
    final query = _db.select(_db.recepcionesUva)
      ..where((t) => t.isDeleted.equals(false))
      ..orderBy([(t) => OrderingTerm.desc(t.fechaRecepcion)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (r) => GrapeReception(
                  id: r.id,
                  proveedorParcelaId: r.proveedorParcelaId,
                  loteVinoId: r.loteVinoId,
                  usuarioId: r.usuarioId,
                  fechaRecepcion: r.fechaRecepcion,
                  variedadUva: r.variedadUva,
                  modoPesaje: r.modoPesaje,
                  tipoContenedor: r.tipoContenedor,
                  taraReferenciaContenedorKg: r.taraReferenciaContenedorKg,
                  cantidadUnidadesTotales: r.cantidadUnidadesTotales,
                  pesoBrutoTotalKg: r.pesoBrutoTotalKg,
                  taraTotalKg: r.taraTotalKg,
                  pesoNetoTotalKg: r.pesoNetoTotalKg,
                  brixIngreso: r.brixIngreso,
                  phIngreso: r.phIngreso,
                  acidezIngresoGl: r.acidezIngresoGl,
                  estado: r.estado,
                ),
              )
              .toList(),
        );
  }

  @override
  Stream<List<ReceptionWeighing>> watchWeighings(String receptionId) {
    final query = _db.select(_db.pesadasRecepcion)
      ..where((t) => t.recepcionUvaId.equals(receptionId))
      ..orderBy([(t) => OrderingTerm.desc(t.numeroPesada)]);

    return query.watch().map(
          (rows) => rows
              .map(
                (p) => ReceptionWeighing(
                  id: p.id,
                  recepcionUvaId: p.recepcionUvaId,
                  numeroPesada: p.numeroPesada,
                  unidadesEnPesada: p.unidadesEnPesada,
                  pesoBrutoKg: p.pesoBrutoKg,
                  taraAplicadaKg: p.taraAplicadaKg,
                  pesoNetoKg: p.pesoNetoKg,
                  fechaPesada: p.fechaPesada,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<ParcelaOption>> listParcelas() async {
    final rows = await (_db.select(_db.proveedoresParcelas)
          ..where((t) => t.isDeleted.equals(false)))
        .get();
    return rows
        .map(
          (p) => ParcelaOption(
            id: p.id,
            codigoParcela: p.codigoParcela,
            variedadPrincipal: p.variedadPrincipal,
          ),
        )
        .toList();
  }

  @override
  Future<EncubadoOptions> listEncubadoOptions() async {
    final vessels = await (_db.select(_db.recipientes)
          ..where(
            (t) => t.isDeleted.equals(false) & t.estado.equals('DISPONIBLE'),
          ))
        .get();
    final profiles = await (_db.select(_db.parametrosFermentacion)
          ..where((t) => t.isDeleted.equals(false)))
        .get();

    return EncubadoOptions(
      vessels: vessels
          .map(
            (v) => AvailableVesselOption(
              id: v.id,
              codigoRecipiente: v.codigoRecipiente,
              capacidadLitros: v.capacidadLitros,
              volumenOcupadoLitros: v.volumenOcupadoLitros,
            ),
          )
          .toList(),
      profiles: profiles
          .map(
            (p) => ProfileOption(
              id: p.id,
              nombrePerfil: p.nombrePerfil,
            ),
          )
          .toList(),
    );
  }

  @override
  Future<void> openReception({
    required ParcelaOption parcela,
    required String userId,
    required String modoPesaje,
    required String tipoContenedor,
    required double taraReferenciaKg,
  }) async {
    final id = uuidGenerator.v4();
    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      await _db.into(_db.recepcionesUva).insert(
            RecepcionesUvaCompanion.insert(
              id: id,
              createdAt: now,
              updatedAt: now,
              proveedorParcelaId: parcela.id,
              usuarioId: userId,
              fechaRecepcion: now,
              variedadUva: parcela.variedadPrincipal,
              modoPesaje: modoPesaje,
              tipoContenedor: tipoContenedor,
              taraReferenciaContenedorKg: Value(taraReferenciaKg),
            ),
          );
      await enqueueOutbox(
        _db,
        entidadNombre: 'recepciones_uva',
        entidadId: id,
        operacion: 'CREATE',
        payload: {
          'id': id,
          'proveedor_parcela_id': parcela.id,
          'variedad_uva': parcela.variedadPrincipal,
          'modo_pesaje': modoPesaje,
          'tipo_contenedor': tipoContenedor,
          'estado': 'EN_PESAJE',
        },
      );
    });
  }

  @override
  Future<void> addWeighing({
    required GrapeReception activeReception,
    required double inputPesoKg,
    required int unidades,
    required double taraReferenciaKg,
  }) async {
    final result = WeighingCalculator.compute(
      modoPesaje: activeReception.modoPesaje,
      inputPesoKg: inputPesoKg,
      taraReferenciaKg: taraReferenciaKg,
    );

    final existing = await (_db.select(_db.pesadasRecepcion)
          ..where((t) => t.recepcionUvaId.equals(activeReception.id)))
        .get();
    final nextNum = existing.length + 1;
    final pesadaId = uuidGenerator.v4();
    final now = DateTime.now().toUtc();

    final newUnits = activeReception.cantidadUnidadesTotales + unidades;
    final newBruto = activeReception.pesoBrutoTotalKg + result.pesoBrutoKg;
    final newTara = activeReception.taraTotalKg + result.taraAplicadaKg;
    final newNeto = activeReception.pesoNetoTotalKg + result.pesoNetoKg;

    await _db.transaction(() async {
      await _db.into(_db.pesadasRecepcion).insert(
            PesadasRecepcionCompanion.insert(
              id: pesadaId,
              createdAt: now,
              updatedAt: now,
              recepcionUvaId: activeReception.id,
              numeroPesada: nextNum,
              unidadesEnPesada: unidades,
              pesoBrutoKg: result.pesoBrutoKg,
              taraAplicadaKg: Value(result.taraAplicadaKg),
              pesoNetoKg: result.pesoNetoKg,
              fechaPesada: now,
            ),
          );

      await (_db.update(_db.recepcionesUva)
            ..where((t) => t.id.equals(activeReception.id)))
          .write(
        RecepcionesUvaCompanion(
          cantidadUnidadesTotales: Value(newUnits),
          pesoBrutoTotalKg: Value(newBruto),
          taraTotalKg: Value(newTara),
          pesoNetoTotalKg: Value(newNeto),
          syncStatus: const Value('PENDING'),
          updatedAt: Value(now),
        ),
      );

      await enqueueOutbox(
        _db,
        entidadNombre: 'pesadas_recepcion',
        entidadId: pesadaId,
        operacion: 'CREATE',
        payload: {
          'id': pesadaId,
          'recepcion_uva_id': activeReception.id,
          'numero_pesada': nextNum,
          'peso_neto_kg': result.pesoNetoKg,
        },
      );

      await enqueueOutbox(
        _db,
        entidadNombre: 'recepciones_uva',
        entidadId: activeReception.id,
        operacion: 'UPDATE',
        payload: {
          'id': activeReception.id,
          'peso_neto_total_kg': newNeto,
          'cantidad_unidades_totales': newUnits,
        },
      );
    });
  }

  @override
  Future<void> closeAndEncubar({
    required GrapeReception activeReception,
    required AvailableVesselOption vessel,
    required ProfileOption profile,
    required String codigoLote,
    required double brix,
    required double ph,
    required double acidez,
    required double mostoLitros,
  }) async {
    final now = DateTime.now().toUtc();
    final loteId = uuidGenerator.v4();
    final newOccupied = (vessel.volumenOcupadoLitros + mostoLitros)
        .clamp(0.0, vessel.capacidadLitros);

    await _db.transaction(() async {
      await _db.into(_db.lotesVino).insert(
            LotesVinoCompanion.insert(
              id: loteId,
              createdAt: now,
              updatedAt: now,
              parametroFermentacionId: profile.id,
              recipienteActualId: Value(vessel.id),
              codigoLote: codigoLote,
              anioCampana: now.year,
              variedadUva: activeReception.variedadUva,
              etapaActual: 'FERMENTACION',
              rendimientoMostoLitros: Value(mostoLitros),
              volumenActualLitros: mostoLitros,
              fechaInicio: now,
            ),
          );

      await (_db.update(_db.recepcionesUva)
            ..where((t) => t.id.equals(activeReception.id)))
          .write(
        RecepcionesUvaCompanion(
          loteVinoId: Value(loteId),
          brixIngreso: Value(brix),
          phIngreso: Value(ph),
          acidezIngresoGl: Value(acidez),
          estadoSanitario: const Value('Sano'),
          estado: const Value('CERRADA'),
          syncStatus: const Value('PENDING'),
          updatedAt: Value(now),
        ),
      );

      await (_db.update(_db.recipientes)..where((t) => t.id.equals(vessel.id)))
          .write(
        RecipientesCompanion(
          volumenOcupadoLitros: Value(newOccupied),
          estado: const Value('OCUPADO'),
          syncStatus: const Value('PENDING'),
          updatedAt: Value(now),
        ),
      );

      await enqueueOutbox(
        _db,
        entidadNombre: 'lotes_vino',
        entidadId: loteId,
        operacion: 'CREATE',
        payload: {
          'id': loteId,
          'codigo_lote': codigoLote,
          'volumen_actual_litros': mostoLitros,
        },
      );

      await enqueueOutbox(
        _db,
        entidadNombre: 'recepciones_uva',
        entidadId: activeReception.id,
        operacion: 'UPDATE',
        payload: {
          'id': activeReception.id,
          'lote_vino_id': loteId,
          'estado': 'CERRADA',
        },
      );

      await enqueueOutbox(
        _db,
        entidadNombre: 'recipientes',
        entidadId: vessel.id,
        operacion: 'UPDATE',
        payload: {
          'id': vessel.id,
          'volumen_ocupado_litros': newOccupied,
          'estado': 'OCUPADO',
        },
      );
    });
  }
}
