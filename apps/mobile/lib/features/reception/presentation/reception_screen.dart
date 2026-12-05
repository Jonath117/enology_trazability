import 'package:drift/drift.dart' hide Column;
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/reception/domain/weighing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ReceptionScreen extends ConsumerStatefulWidget {
  const ReceptionScreen({super.key});

  @override
  ConsumerState<ReceptionScreen> createState() => _ReceptionScreenState();
}

class _ReceptionScreenState extends ConsumerState<ReceptionScreen> {
  final _pesoCtrl = TextEditingController();
  final _unidadesCtrl = TextEditingController(text: '2');
  final _taraCustomCtrl = TextEditingController(text: '2.70');
  String? _error;

  @override
  void dispose() {
    _pesoCtrl.dispose();
    _unidadesCtrl.dispose();
    _taraCustomCtrl.dispose();
    super.dispose();
  }

  Future<void> _openNewReceptionDialog(AppDatabase db, String userId) async {
    final parcelas = await (db.select(db.proveedoresParcelas)
          ..where((t) => t.isDeleted.equals(false)))
        .get();
    if (parcelas.isEmpty || !mounted) return;

    var selectedParcela = parcelas.first;
    var modoPesaje = 'BALANZA_TARADA_NETO';
    var tipoContenedor = 'CAJA_ESTANDAR';
    var taraRef = 2.70;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => AlertDialog(
          title: const Text('Nueva Recepción (Planilla RB 06)'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedParcela.id,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Proveedor / Parcela'),
                  items: parcelas
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(
                            '${p.codigoParcela} (${p.variedadPrincipal})',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (id) {
                    setModal(() {
                      selectedParcela = parcelas.firstWhere((p) => p.id == id);
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tipoContenedor,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Perfil de Contenedor'),
                  items: const [
                    DropdownMenuItem(
                      value: 'CAJA_ESTANDAR',
                      child: Text(
                        '2 Cajas Plásticas (2.70 kg)',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'TACHO_TRASVASE',
                      child: Text(
                        'Tacho de Trasvase (~8.00 kg)',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) {
                    setModal(() {
                      tipoContenedor = v!;
                      taraRef = v == 'CAJA_ESTANDAR' ? 2.70 : 8.00;
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: modoPesaje,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Modo de Balanza'),
                  items: const [
                    DropdownMenuItem(
                      value: 'BALANZA_TARADA_NETO',
                      child: Text(
                        'Balanza Tarada (Ingresa Neto)',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'PESO_BRUTO_MENOS_TARA',
                      child: Text(
                        'Peso Bruto menos Tara',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) => setModal(() => modoPesaje = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final id = uuidGenerator.v4();
                final now = DateTime.now().toUtc();
                await db.transaction(() async {
                  await db.into(db.recepcionesUva).insert(
                        RecepcionesUvaCompanion.insert(
                          id: id,
                          createdAt: now,
                          updatedAt: now,
                          proveedorParcelaId: selectedParcela.id,
                          usuarioId: userId,
                          fechaRecepcion: now,
                          variedadUva: selectedParcela.variedadPrincipal,
                          modoPesaje: modoPesaje,
                          tipoContenedor: tipoContenedor,
                          taraReferenciaContenedorKg: Value(taraRef),
                        ),
                      );
                  await enqueueOutbox(
                    db,
                    entidadNombre: 'recepciones_uva',
                    entidadId: id,
                    operacion: 'CREATE',
                    payload: {
                      'id': id,
                      'proveedor_parcela_id': selectedParcela.id,
                      'variedad_uva': selectedParcela.variedadPrincipal,
                      'modo_pesaje': modoPesaje,
                      'tipo_contenedor': tipoContenedor,
                      'estado': 'EN_PESAJE',
                    },
                  );
                });
                _taraCustomCtrl.text = taraRef.toStringAsFixed(2);
                _unidadesCtrl.text = tipoContenedor == 'CAJA_ESTANDAR' ? '2' : '1';
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Abrir Recepción'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addWeighing(AppDatabase db, RecepcionUvaRow active) async {
    setState(() => _error = null);
    final inputPeso = double.tryParse(_pesoCtrl.text.replaceAll(',', '.'));
    final unidades = int.tryParse(_unidadesCtrl.text) ?? 0;
    final tara = double.tryParse(_taraCustomCtrl.text.replaceAll(',', '.')) ??
        active.taraReferenciaContenedorKg;

    if (inputPeso == null || unidades < 1) {
      setState(() => _error = 'Ingresa un peso válido (> 0) y unidades (>= 1).');
      return;
    }

    try {
      final result = WeighingCalculator.compute(
        modoPesaje: active.modoPesaje,
        inputPesoKg: inputPeso,
        taraReferenciaKg: tara,
      );

      final existing = await (db.select(db.pesadasRecepcion)
            ..where((t) => t.recepcionUvaId.equals(active.id)))
          .get();
      final nextNum = existing.length + 1;
      final pesadaId = uuidGenerator.v4();
      final now = DateTime.now().toUtc();

      await db.transaction(() async {
        await db.into(db.pesadasRecepcion).insert(
              PesadasRecepcionCompanion.insert(
                id: pesadaId,
                createdAt: now,
                updatedAt: now,
                recepcionUvaId: active.id,
                numeroPesada: nextNum,
                unidadesEnPesada: unidades,
                pesoBrutoKg: result.pesoBrutoKg,
                taraAplicadaKg: Value(result.taraAplicadaKg),
                pesoNetoKg: result.pesoNetoKg,
                fechaPesada: now,
              ),
            );

        final newUnits = active.cantidadUnidadesTotales + unidades;
        final newBruto = active.pesoBrutoTotalKg + result.pesoBrutoKg;
        final newTara = active.taraTotalKg + result.taraAplicadaKg;
        final newNeto = active.pesoNetoTotalKg + result.pesoNetoKg;

        await (db.update(db.recepcionesUva)..where((t) => t.id.equals(active.id)))
            .write(
          RecepcionesUvaCompanion(
            cantidadUnidadesTotales: Value(newUnits),
            pesoBrutoTotalKg: Value(newBruto),
            taraTotalKg: Value(newTara),
            pesoNetoTotalKg: Value(newNeto),
            updatedAt: Value(now),
          ),
        );

        await enqueueOutbox(
          db,
          entidadNombre: 'pesadas_recepcion',
          entidadId: pesadaId,
          operacion: 'CREATE',
          payload: {
            'id': pesadaId,
            'recepcion_uva_id': active.id,
            'numero_pesada': nextNum,
            'peso_neto_kg': result.pesoNetoKg,
          },
        );
      });

      _pesoCtrl.clear();
    } on ArgumentError catch (e) {
      setState(() => _error = e.message.toString());
    }
  }

  Future<void> _closeAndEncubarDialog(
    AppDatabase db,
    RecepcionUvaRow active,
    int pesadasCount,
  ) async {
    if (pesadasCount < 1) {
      setState(() => _error = 'Registra al menos 1 pesada antes de cerrar la recepción.');
      return;
    }

    final vessels = await (db.select(db.recipientes)
          ..where((t) => t.isDeleted.equals(false) & t.estado.equals('DISPONIBLE')))
        .get();
    final profiles = await (db.select(db.parametrosFermentacion)
          ..where((t) => t.isDeleted.equals(false)))
        .get();

    if (vessels.isEmpty || profiles.isEmpty || !mounted) {
      setState(() => _error = 'Se necesita un recipiente DISPONIBLE y un perfil térmico.');
      return;
    }

    final brixCtrl = TextEditingController(text: '24.0');
    final phCtrl = TextEditingController(text: '3.48');
    final acidezCtrl = TextEditingController(text: '5.9');
    final codigoCtrl = TextEditingController(
      text: 'L-${active.variedadUva.substring(0, 2).toUpperCase()}-${DateTime.now().minute}',
    );
    final mostoCtrl = TextEditingController(
      text: (active.pesoNetoTotalKg * 0.68).toStringAsFixed(1),
    );
    var selectedVessel = vessels.first;
    var selectedProfile = profiles.first;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => AlertDialog(
          title: const Text('Cerrar RB 06 y Encubar Lote'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codigoCtrl,
                  decoration: const InputDecoration(labelText: 'Código de Lote (ej. 2Ta26)'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: brixCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: '°Brix [5–35]'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: phCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'pH [2–5]'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: acidezCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Acidez (g/L)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: mostoCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Mosto (L)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: selectedVessel.id,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Tanque / Recipiente'),
                  items: vessels
                      .map(
                        (v) => DropdownMenuItem(
                          value: v.id,
                          child: Text(
                            '${v.codigoRecipiente} (${v.capacidadLitros.toStringAsFixed(0)} L)',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (id) => setModal(
                    () => selectedVessel = vessels.firstWhere((v) => v.id == id),
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: selectedProfile.id,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Perfil de Fermentación'),
                  items: profiles
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.id,
                          child: Text(
                            p.nombrePerfil,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (id) => setModal(
                    () => selectedProfile = profiles.firstWhere((p) => p.id == id),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final brix = double.tryParse(brixCtrl.text) ?? 0;
                final ph = double.tryParse(phCtrl.text) ?? 0;
                final acidez = double.tryParse(acidezCtrl.text) ?? 0;
                final mosto = double.tryParse(mostoCtrl.text) ?? 0;
                final codigo = codigoCtrl.text.trim();
                if (codigo.isEmpty ||
                    brix < 5 ||
                    brix > 35 ||
                    ph < 2 ||
                    ph > 5 ||
                    acidez <= 0 ||
                    mosto <= 0) {
                  return;
                }

                final now = DateTime.now().toUtc();
                final loteId = uuidGenerator.v4();
                await db.transaction(() async {
                  await db.into(db.lotesVino).insert(
                        LotesVinoCompanion.insert(
                          id: loteId,
                          createdAt: now,
                          updatedAt: now,
                          parametroFermentacionId: selectedProfile.id,
                          recipienteActualId: Value(selectedVessel.id),
                          codigoLote: codigo,
                          anioCampana: now.year,
                          variedadUva: active.variedadUva,
                          etapaActual: 'FERMENTACION',
                          rendimientoMostoLitros: Value(mosto),
                          volumenActualLitros: mosto,
                          fechaInicio: now,
                        ),
                      );
                  await (db.update(db.recepcionesUva)
                        ..where((t) => t.id.equals(active.id)))
                      .write(
                    RecepcionesUvaCompanion(
                      loteVinoId: Value(loteId),
                      brixIngreso: Value(brix),
                      phIngreso: Value(ph),
                      acidezIngresoGl: Value(acidez),
                      estadoSanitario: const Value('Sano'),
                      estado: const Value('CERRADA'),
                      updatedAt: Value(now),
                    ),
                  );
                  await (db.update(db.recipientes)
                        ..where((t) => t.id.equals(selectedVessel.id)))
                      .write(
                    RecipientesCompanion(
                      volumenOcupadoLitros: Value(
                        (selectedVessel.volumenOcupadoLitros + mosto)
                            .clamp(0.0, selectedVessel.capacidadLitros),
                      ),
                      estado: const Value('OCUPADO'),
                      updatedAt: Value(now),
                    ),
                  );
                  await enqueueOutbox(
                    db,
                    entidadNombre: 'lotes_vino',
                    entidadId: loteId,
                    operacion: 'CREATE',
                    payload: {
                      'id': loteId,
                      'codigo_lote': codigo,
                      'volumen_actual_litros': mosto,
                    },
                  );
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Confirmar Encubado'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final userId = ref.watch(authProvider).currentUser?.id ?? DemoSeedService.enologoId;

    return StreamBuilder<List<RecepcionUvaRow>>(
      stream: (db.select(db.recepcionesUva)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.fechaRecepcion)]))
          .watch(),
      builder: (context, snap) {
        final all = snap.data ?? const <RecepcionUvaRow>[];
        final active = all.where((r) => r.estado == 'EN_PESAJE').firstOrNull;
        final closed = all.where((r) => r.estado == 'CERRADA').toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (active == null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(Icons.scale, size: 42, color: AppTheme.winePrimary),
                      const SizedBox(height: 8),
                      const Text(
                        'Sin recepción activa en báscula',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Inicia una planilla RB 06 para registrar pesadas por tandas de cajas o tachos en SQLite WAL.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      FilledButton.icon(
                        onPressed: () => _openNewReceptionDialog(db, userId),
                        icon: const Icon(Icons.add),
                        label: const Text('Nueva Recepción RB 06'),
                      ),
                    ],
                  ),
                ),
              )
            else
              StreamBuilder<List<PesadaRecepcionRow>>(
                stream: (db.select(db.pesadasRecepcion)
                      ..where((t) => t.recepcionUvaId.equals(active.id))
                      ..orderBy([(t) => OrderingTerm.desc(t.numeroPesada)]))
                    .watch(),
                builder: (context, pesSnap) {
                  final pesadas = pesSnap.data ?? const <PesadaRecepcionRow>[];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        color: AppTheme.winePrimary,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'RB 06 ACTIVA • ${active.variedadUva}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${pesadas.length} pesadas | ${active.pesoNetoTotalKg.toStringAsFixed(2)} kg netos',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${active.cantidadUnidadesTotales} unidades • ${active.modoPesaje}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: TextField(
                                      controller: _pesoCtrl,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(decimal: true),
                                      onSubmitted: (_) => _addWeighing(db, active),
                                      decoration: InputDecoration(
                                        labelText: active.modoPesaje == 'BALANZA_TARADA_NETO'
                                            ? 'Peso Neto (kg)'
                                            : 'Peso Bruto (kg)',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextField(
                                      controller: _unidadesCtrl,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(labelText: 'Uds'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: TextField(
                                      controller: _taraCustomCtrl,
                                      keyboardType:
                                          const TextInputType.numberWithOptions(decimal: true),
                                      decoration: const InputDecoration(labelText: 'Tara kg'),
                                    ),
                                  ),
                                ],
                              ),
                              if (_error != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  _error!,
                                  style: const TextStyle(
                                    color: AppTheme.statusCritical,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: FilledButton.icon(
                                      onPressed: () => _addWeighing(db, active),
                                      icon: const Icon(Icons.add_circle_outline),
                                      label: const Text('Agregar Pesada'),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton.icon(
                                    onPressed: () => _closeAndEncubarDialog(
                                      db,
                                      active,
                                      pesadas.length,
                                    ),
                                    icon: const Icon(Icons.check),
                                    label: const Text('Encubar'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...pesadas.map(
                        (p) => Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppTheme.winePrimary.withValues(alpha: 0.12),
                              child: Text('#${p.numeroPesada}'),
                            ),
                            title: Text(
                              '${p.pesoNetoKg.toStringAsFixed(2)} kg netos',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              'Bruto: ${p.pesoBrutoKg.toStringAsFixed(2)} kg | Tara: ${p.taraAplicadaKg.toStringAsFixed(2)} kg | ${p.unidadesEnPesada} uds',
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            const SizedBox(height: 20),
            Text(
              'Recepciones cerradas',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            ...closed.map(
              (r) => Card(
                child: ListTile(
                  leading: const Icon(Icons.verified, color: AppTheme.statusOk),
                  title: Text(
                    '${r.variedadUva} — ${r.pesoNetoTotalKg.toStringAsFixed(2)} kg netos',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${r.cantidadUnidadesTotales} uds • Brix: ${r.brixIngreso?.toStringAsFixed(1) ?? '-'} • pH: ${r.phIngreso?.toStringAsFixed(2) ?? '-'} • ${DateFormat('dd/MM HH:mm').format(r.fechaRecepcion.toLocal())}',
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
