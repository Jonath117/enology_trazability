import 'package:drift/drift.dart' hide Column;
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatalogsScreen extends ConsumerStatefulWidget {
  const CatalogsScreen({super.key});

  @override
  ConsumerState<CatalogsScreen> createState() => _CatalogsScreenState();
}

class _CatalogsScreenState extends ConsumerState<CatalogsScreen> {
  int _sectionIndex = 0;

  Future<void> _showNewVesselDialog(AppDatabase db) async {
    final codeCtrl = TextEditingController();
    final capCtrl = TextEditingController(text: '2500');
    final unitsCtrl = TextEditingController(text: '1');
    var tipo = 'TANQUE_ACERO';
    var material = 'ACERO_INOX';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nuevo Recipiente'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Código (ej. TQ-INOX-03)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: tipo,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: const [
                    DropdownMenuItem(value: 'TANQUE_ACERO', child: Text('Tanque Acero')),
                    DropdownMenuItem(value: 'GRUPO_BARRICAS', child: Text('Grupo de Barricas')),
                    DropdownMenuItem(value: 'CUBA_HORMIGON', child: Text('Cuba Hormigón')),
                  ],
                  onChanged: (v) => setModalState(() => tipo = v!),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: material,
                  decoration: const InputDecoration(labelText: 'Material / Roble'),
                  items: const [
                    DropdownMenuItem(value: 'ACERO_INOX', child: Text('Acero Inoxidable')),
                    DropdownMenuItem(value: 'ROBLE_FRANCES', child: Text('Roble Francés')),
                    DropdownMenuItem(value: 'ROBLE_AMERICANO', child: Text('Roble Americano')),
                    DropdownMenuItem(value: 'ROBLE_MIXTO', child: Text('Roble Mixto')),
                  ],
                  onChanged: (v) => setModalState(() => material = v!),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: unitsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Unidades (>= 1)'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: capCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Capacidad total (L)'),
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
                final code = codeCtrl.text.trim();
                final cap = double.tryParse(capCtrl.text) ?? 0;
                final units = int.tryParse(unitsCtrl.text) ?? 0;
                if (code.isEmpty || cap <= 0 || units < 1) return;

                final id = uuidGenerator.v4();
                final now = DateTime.now().toUtc();
                await db.transaction(() async {
                  await db.into(db.recipientes).insert(
                        RecipientesCompanion.insert(
                          id: id,
                          createdAt: now,
                          updatedAt: now,
                          codigoRecipiente: code,
                          tipo: tipo,
                          materialRoble: material,
                          cantidadUnidades: Value(units),
                          capacidadLitros: cap,
                        ),
                      );
                  await enqueueOutbox(
                    db,
                    entidadNombre: 'recipientes',
                    entidadId: id,
                    operacion: 'CREATE',
                    payload: {
                      'id': id,
                      'codigo_recipiente': code,
                      'tipo': tipo,
                      'material_roble': material,
                      'cantidad_unidades': units,
                      'capacidad_litros': cap,
                    },
                  );
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNewProfileDialog(AppDatabase db) async {
    final nameCtrl = TextEditingController();
    final minCtrl = TextEditingController(text: '20.0');
    final maxCtrl = TextEditingController(text: '28.0');
    final deltaCtrl = TextEditingController(text: '4.0');
    var estilo = 'TINTO_JOVEN';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nuevo Perfil de Fermentación'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre del perfil'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: estilo,
                  decoration: const InputDecoration(labelText: 'Estilo de vino'),
                  items: const [
                    DropdownMenuItem(value: 'TINTO_JOVEN', child: Text('Tinto Joven')),
                    DropdownMenuItem(value: 'TINTO_CRIANZA', child: Text('Tinto Crianza')),
                    DropdownMenuItem(value: 'BLANCO', child: Text('Blanco')),
                    DropdownMenuItem(value: 'ROSADO', child: Text('Rosado')),
                  ],
                  onChanged: (v) => setModalState(() => estilo = v!),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: minCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'T. Mín (°C)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: maxCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'T. Máx (°C)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: deltaCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Caída mín. densidad/día (g/L)'),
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
                final name = nameCtrl.text.trim();
                final minT = double.tryParse(minCtrl.text) ?? -1;
                final maxT = double.tryParse(maxCtrl.text) ?? -1;
                final delta = double.tryParse(deltaCtrl.text) ?? 0;
                if (name.isEmpty || minT < 0 || maxT > 45 || minT >= maxT || delta <= 0) {
                  return;
                }

                final id = uuidGenerator.v4();
                final now = DateTime.now().toUtc();
                await db.transaction(() async {
                  await db.into(db.parametrosFermentacion).insert(
                        ParametrosFermentacionCompanion.insert(
                          id: id,
                          createdAt: now,
                          updatedAt: now,
                          nombrePerfil: name,
                          estiloVino: estilo,
                          tempMinC: minT,
                          tempMaxC: maxT,
                          deltaDensidadMinDiaria: delta,
                          frecuenciaMedicionHoras: 8,
                        ),
                      );
                  await enqueueOutbox(
                    db,
                    entidadNombre: 'parametros_fermentacion',
                    entidadId: id,
                    operacion: 'CREATE',
                    payload: {
                      'id': id,
                      'nombre_perfil': name,
                      'estilo_vino': estilo,
                      'temp_min_c': minT,
                      'temp_max_c': maxT,
                      'delta_densidad_min_diaria': delta,
                    },
                  );
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final isChief = ref.watch(authProvider).isChiefEnologist;

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Recipientes'), icon: Icon(Icons.storage)),
                ButtonSegment(value: 1, label: Text('Perfiles Térmicos'), icon: Icon(Icons.tune)),
              ],
              selected: {_sectionIndex},
              onSelectionChanged: (s) => setState(() => _sectionIndex = s.first),
            ),
          ),
          if (!isChief)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text('Vista de solo lectura (alta reservada a ENOLOGO_JEFE).'),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: _sectionIndex == 0
                ? StreamBuilder<List<RecipienteRow>>(
                    stream: (db.select(db.recipientes)
                          ..where((t) => t.isDeleted.equals(false))
                          ..orderBy([(t) => OrderingTerm.asc(t.codigoRecipiente)]))
                        .watch(),
                    builder: (context, snap) {
                      final items = snap.data ?? const <RecipienteRow>[];
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        itemBuilder: (context, idx) {
                          final r = items[idx];
                          final ratio = (r.volumenOcupadoLitros / r.capacidadLitros)
                              .clamp(0.0, 1.0);
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        r.codigoRecipiente,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Chip(
                                        label: Text(r.estado),
                                        backgroundColor: r.estado == 'OCUPADO'
                                            ? AppTheme.winePrimary.withValues(alpha: 0.12)
                                            : AppTheme.statusOk.withValues(alpha: 0.12),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${r.tipo} • ${r.materialRoble} • ${r.cantidadUnidades} ud(s)',
                                    style: const TextStyle(color: Colors.black54),
                                  ),
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(value: ratio),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${r.volumenOcupadoLitros.toStringAsFixed(0)} / ${r.capacidadLitros.toStringAsFixed(0)} L',
                                    style: Theme.of(context).textTheme.labelMedium,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  )
                : StreamBuilder<List<ParametroFermentacionRow>>(
                    stream: (db.select(db.parametrosFermentacion)
                          ..where((t) => t.isDeleted.equals(false))
                          ..orderBy([(t) => OrderingTerm.asc(t.nombrePerfil)]))
                        .watch(),
                    builder: (context, snap) {
                      final items = snap.data ?? const <ParametroFermentacionRow>[];
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: items.length,
                        itemBuilder: (context, idx) {
                          final p = items[idx];
                          return Card(
                            child: ListTile(
                              leading: const Icon(Icons.thermostat, color: AppTheme.winePrimary),
                              title: Text(
                                p.nombrePerfil,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                '${p.estiloVino} • Rango: ${p.tempMinC.toStringAsFixed(1)}–${p.tempMaxC.toStringAsFixed(1)} °C • Δ ≥ ${p.deltaDensidadMinDiaria} g/L/día',
                              ),
                              trailing: Text('c/${p.frecuenciaMedicionHoras}h'),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: isChief
          ? FloatingActionButton.extended(
              onPressed: () => _sectionIndex == 0
                  ? _showNewVesselDialog(db)
                  : _showNewProfileDialog(db),
              icon: const Icon(Icons.add),
              label: Text(_sectionIndex == 0 ? 'Nuevo Recipiente' : 'Nuevo Perfil'),
            )
          : null,
    );
  }
}
