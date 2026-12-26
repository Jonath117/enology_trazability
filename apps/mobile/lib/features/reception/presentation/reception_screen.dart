import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/core/widgets/status_chip.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/reception/domain/entities/reception_models.dart';
import 'package:enology_mobile/features/reception/presentation/viewmodels/reception_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ReceptionScreen extends ConsumerStatefulWidget {
  const ReceptionScreen({super.key});

  @override
  ConsumerState<ReceptionScreen> createState() => _ReceptionScreenState();
}

class _ReceptionScreenState extends ConsumerState<ReceptionScreen> {
  int _sectionIndex = 0;
  final _pesoCtrl = TextEditingController();
  final _unidadesCtrl = TextEditingController(text: '2');
  final _taraCustomCtrl = TextEditingController(text: '2.70');

  @override
  void dispose() {
    _pesoCtrl.dispose();
    _unidadesCtrl.dispose();
    _taraCustomCtrl.dispose();
    super.dispose();
  }

  Future<void> _openNewReceptionDialog() async {
    final vm = ref.read(receptionViewModelProvider.notifier);
    final parcelas = await vm.loadParcelas();
    if (parcelas.isEmpty || !mounted) return;

    var selectedParcela = parcelas.first;
    var authorizedSample =
        await vm.loadLatestAuthorizedSample(selectedParcela.id);
    if (!mounted) return;
    var loadingSample = false;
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
                  decoration: const InputDecoration(
                    labelText: 'Proveedor / Parcela',
                  ),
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
                  onChanged: (id) async {
                    if (id == null) return;
                    final next = parcelas.firstWhere((p) => p.id == id);
                    setModal(() {
                      selectedParcela = next;
                      loadingSample = true;
                    });
                    final fetched = await vm.loadLatestAuthorizedSample(next.id);
                    if (!ctx.mounted || selectedParcela.id != next.id) return;
                    setModal(() {
                      authorizedSample = fetched;
                      loadingSample = false;
                    });
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tipoContenedor,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Perfil de Contenedor',
                  ),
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
                  decoration: const InputDecoration(
                    labelText: 'Modo de Balanza',
                  ),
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
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (authorizedSample != null
                            ? AppTheme.statusOk
                            : AppTheme.statusWarning)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        authorizedSample != null
                            ? Icons.verified_outlined
                            : Icons.warning_amber_rounded,
                        size: 18,
                        color: authorizedSample != null
                            ? AppTheme.statusOk
                            : AppTheme.statusWarning,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          loadingSample
                              ? 'Verificando muestreo autorizado...'
                              : (authorizedSample != null
                                  ? 'Vinculado a muestreo autorizado: ${authorizedSample!.gradosBrix.toStringAsFixed(1)} °Brix • pH ${authorizedSample!.ph.toStringAsFixed(2)}'
                                  : 'Sin cosecha autorizada para esta parcela. Puedes continuar si es un ingreso excepcional.'),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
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
                final ok = await vm.openReception(
                  parcela: selectedParcela,
                  modoPesaje: modoPesaje,
                  tipoContenedor: tipoContenedor,
                  taraReferenciaKg: taraRef,
                  muestreoMadurezId: authorizedSample?.id,
                );
                if (ok) {
                  _taraCustomCtrl.text = taraRef.toStringAsFixed(2);
                  _unidadesCtrl.text =
                      tipoContenedor == 'CAJA_ESTANDAR' ? '2' : '1';
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Abrir Recepción'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addWeighing(GrapeReception active) async {
    final vm = ref.read(receptionViewModelProvider.notifier);
    vm.setError(null);

    final inputPeso = double.tryParse(_pesoCtrl.text.replaceAll(',', '.'));
    final unidades = int.tryParse(_unidadesCtrl.text) ?? 0;
    final tara = double.tryParse(_taraCustomCtrl.text.replaceAll(',', '.')) ??
        active.taraReferenciaContenedorKg;

    if (inputPeso == null || unidades < 1) {
      vm.setError('Ingresa un peso válido (> 0) y unidades (>= 1).');
      return;
    }

    final ok = await vm.addWeighing(
      activeReception: active,
      inputPesoKg: inputPeso,
      unidades: unidades,
      taraReferenciaKg: tara,
    );
    if (ok) {
      _pesoCtrl.clear();
    }
  }

  Future<void> _closeAndEncubarDialog(
    GrapeReception active,
    int pesadasCount,
  ) async {
    final vm = ref.read(receptionViewModelProvider.notifier);
    if (pesadasCount < 1) {
      vm.setError('Registra al menos 1 pesada antes de cerrar la recepción.');
      return;
    }

    final options = await vm.loadEncubadoOptions();
    if (options.vessels.isEmpty || options.profiles.isEmpty || !mounted) {
      vm.setError('Se necesita un recipiente DISPONIBLE y un perfil térmico.');
      return;
    }

    final brixCtrl = TextEditingController(text: '24.0');
    final phCtrl = TextEditingController(text: '3.48');
    final acidezCtrl = TextEditingController(text: '5.9');
    final codigoCtrl = TextEditingController(
      text:
          'L-${active.variedadUva.substring(0, 2).toUpperCase()}-${DateTime.now().minute}',
    );
    final mostoCtrl = TextEditingController(
      text: (active.pesoNetoTotalKg * 0.68).toStringAsFixed(1),
    );
    var selectedVessel = options.vessels.first;
    var selectedProfile = options.profiles.first;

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
                  decoration: const InputDecoration(
                    labelText: 'Código de Lote (ej. 2Ta26)',
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: brixCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration:
                            const InputDecoration(labelText: '°Brix [5–35]'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: phCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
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
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration:
                            const InputDecoration(labelText: 'Acidez (g/L)'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: mostoCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration:
                            const InputDecoration(labelText: 'Mosto (L)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: selectedVessel.id,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Tanque / Recipiente',
                  ),
                  items: options.vessels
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
                    () => selectedVessel =
                        options.vessels.firstWhere((v) => v.id == id),
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: selectedProfile.id,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Perfil de Fermentación',
                  ),
                  items: options.profiles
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
                    () => selectedProfile =
                        options.profiles.firstWhere((p) => p.id == id),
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

                await vm.closeAndEncubar(
                  activeReception: active,
                  vessel: selectedVessel,
                  profile: selectedProfile,
                  codigoLote: codigo,
                  brix: brix,
                  ph: ph,
                  acidez: acidez,
                  mostoLitros: mosto,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Confirmar Encubado'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openNewMaturityDialog() async {
    final vm = ref.read(receptionViewModelProvider.notifier);
    final parcelas = await vm.loadParcelas();
    if (parcelas.isEmpty || !mounted) return;

    final isChief = ref.read(authProvider).isChiefEnologist;
    var selectedParcela = parcelas.first;
    final brixCtrl = TextEditingController(text: '23.5');
    final phCtrl = TextEditingController(text: '3.45');
    final acidezCtrl = TextEditingController(text: '6.0');
    final sanitarioCtrl = TextEditingController(text: 'Óptimo — Sin botritis');
    final obsCtrl = TextEditingController();
    var autorizado = false;
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => AlertDialog(
          title: const Text('Nuevo Muestreo de Madurez'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedParcela.id,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Proveedor / Parcela',
                  ),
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
                  onChanged: (id) => setModal(
                    () => selectedParcela =
                        parcelas.firstWhere((p) => p.id == id),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: brixCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: '°Brix [5–35]',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: phCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'pH [2–5]',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: acidezCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Acidez total (g/L)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: sanitarioCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Estado sanitario',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: obsCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Observaciones (opcional)',
                  ),
                ),
                if (isChief) ...[
                  const SizedBox(height: 6),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Autorizar cosecha inmediatamente'),
                    value: autorizado,
                    onChanged: (v) => setModal(() => autorizado = v),
                  ),
                ],
                if (dialogError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    dialogError!,
                    style: const TextStyle(
                      color: AppTheme.statusCritical,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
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
                final brix =
                    double.tryParse(brixCtrl.text.replaceAll(',', '.')) ?? -1;
                final ph =
                    double.tryParse(phCtrl.text.replaceAll(',', '.')) ?? -1;
                final acidez =
                    double.tryParse(acidezCtrl.text.replaceAll(',', '.')) ?? 0;

                final err = await vm.recordMaturitySample(
                  parcela: selectedParcela,
                  brix: brix,
                  ph: ph,
                  acidezTotalGl: acidez,
                  estadoSanitario: sanitarioCtrl.text,
                  autorizadoCosecha: autorizado,
                  observaciones: obsCtrl.text,
                );
                if (err != null) {
                  setModal(() => dialogError = err);
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar Muestreo'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final receptionsAsync = ref.watch(receptionsStreamProvider);
    final samples =
        ref.watch(maturitySamplesStreamProvider).value ?? const <MaturitySample>[];
    final sampleById = {for (final s in samples) s.id: s};
    final linkedSampleIds = (receptionsAsync.value ?? const <GrapeReception>[])
        .where((r) => r.muestreoMadurezId != null)
        .map((r) => r.muestreoMadurezId!)
        .toSet();
    final vmState = ref.watch(receptionViewModelProvider);
    final isChief = ref.watch(authProvider).isChiefEnologist;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: SegmentedButton<int>(
            segments: const [
              ButtonSegment(
                value: 0,
                label: Text('Pesaje RB 06'),
                icon: Icon(Icons.scale),
              ),
              ButtonSegment(
                value: 1,
                label: Text('Madurez'),
                icon: Icon(Icons.biotech),
              ),
            ],
            selected: {_sectionIndex},
            onSelectionChanged: (s) => setState(() => _sectionIndex = s.first),
          ),
        ),
        Expanded(
          child: _sectionIndex == 0
              ? receptionsAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, _) =>
                      Center(child: Text('Error al cargar recepciones: $err')),
                  data: (all) {
                    final active =
                        all.where((r) => r.estado == 'EN_PESAJE').firstOrNull;
                    final closed =
                        all.where((r) => r.estado == 'CERRADA').toList();

                    return ListView(
                      padding: const EdgeInsets.all(AppSpacing.margin),
                      children: [
                        if (active == null)
                          Card(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.lg),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Center(
                                    child: Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryFixed,
                                        borderRadius: BorderRadius.circular(
                                          AppRadii.card,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.scale,
                                        size: 26,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(
                                    'Sin recepción activa en báscula',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.headlineSm.copyWith(
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    'Inicia una planilla RB 06 para registrar pesadas por tandas de cajas o tachos en SQLite WAL.',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.bodyMd.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.md),
                                  FilledButton.icon(
                                    onPressed: _openNewReceptionDialog,
                                    icon: const Icon(Icons.add),
                                    label: const Text('Nueva Recepción RB 06'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          _ActiveReceptionSection(
                            active: active,
                            maturityNote: _maturityNote(
                              active.muestreoMadurezId,
                              sampleById,
                            ),
                            weighings: ref
                                    .watch(receptionWeighingsProvider(active.id))
                                    .value ??
                                const <ReceptionWeighing>[],
                            pesoCtrl: _pesoCtrl,
                            unidadesCtrl: _unidadesCtrl,
                            taraCustomCtrl: _taraCustomCtrl,
                            errorMessage: vmState.errorMessage,
                            isBusy: vmState.isBusy,
                            onAddWeighing: () => _addWeighing(active),
                            onCloseAndEncubar: (count) =>
                                _closeAndEncubarDialog(active, count),
                          ),
                        const SizedBox(height: AppSpacing.lg),
                        Text(
                          'Recepciones cerradas',
                          style: AppTypography.headlineSm.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ...closed.map(
                          (r) {
                            final note = _maturityNote(
                              r.muestreoMadurezId,
                              sampleById,
                            );
                            return Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.verified,
                                  color: AppColors.statusOk,
                                ),
                                title: Text(
                                  '${r.variedadUva} — ${r.pesoNetoTotalKg.toStringAsFixed(2)} kg netos',
                                  style: AppTypography.labelLg.copyWith(
                                    fontFeatures: AppTypography.tabularNumbers,
                                  ),
                                ),
                                subtitle: Text(
                                  '${r.cantidadUnidadesTotales} uds • Brix: ${r.brixIngreso?.toStringAsFixed(1) ?? '-'} • pH: ${r.phIngreso?.toStringAsFixed(2) ?? '-'} • ${DateFormat('dd/MM HH:mm').format(r.fechaRecepcion.toLocal())}${note != null ? '\n$note' : ''}',
                                  style: AppTypography.bodySm.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    fontFeatures: AppTypography.tabularNumbers,
                                  ),
                                ),
                                isThreeLine: note != null,
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                )
              : _MaturityTab(
                  isChief: isChief,
                  linkedSampleIds: linkedSampleIds,
                  onAddSample: _openNewMaturityDialog,
                  onToggleAuthorize: (sample) async {
                    final err = await ref
                        .read(receptionViewModelProvider.notifier)
                        .setHarvestAuthorization(
                          sampleId: sample.id,
                          authorized: !sample.autorizadoCosecha,
                        );
                    if (err != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(err)),
                      );
                    }
                  },
                ),
        ),
      ],
    );
  }

  static String? _maturityNote(
    String? muestreoId,
    Map<String, MaturitySample> sampleById,
  ) {
    if (muestreoId == null) return null;
    final s = sampleById[muestreoId];
    if (s == null) return 'Muestreo vinculado';
    if (!s.autorizadoCosecha) {
      return 'Muestreo vinculado · Revocado posteriormente';
    }
    return 'Muestreo autorizado: ${s.gradosBrix.toStringAsFixed(1)} °Brix';
  }
}

class _MaturityTab extends ConsumerWidget {
  const _MaturityTab({
    required this.isChief,
    required this.linkedSampleIds,
    required this.onAddSample,
    required this.onToggleAuthorize,
  });

  final bool isChief;
  final Set<String> linkedSampleIds;
  final VoidCallback onAddSample;
  final ValueChanged<MaturitySample> onToggleAuthorize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final samplesAsync = ref.watch(maturitySamplesStreamProvider);
    final samples = samplesAsync.value ?? const <MaturitySample>[];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        FilledButton.icon(
          onPressed: onAddSample,
          icon: const Icon(Icons.add),
          label: const Text('Nuevo Muestreo de Madurez'),
        ),
        const SizedBox(height: 12),
        if (samples.isEmpty)
          const Card(
            child: ListTile(
              leading: Icon(Icons.biotech, color: AppTheme.winePrimary),
              title: Text('Sin muestreos registrados'),
              subtitle: Text(
                'Registra °Brix, pH y acidez en parcela para autorizar vendimia.',
              ),
            ),
          )
        else
          ...samples.map(
            (s) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${s.codigoParcela} • ${s.variedadUva}',
                            style: AppTypography.labelLg.copyWith(
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        StatusChip(
                          label: s.autorizadoCosecha
                              ? 'Cosecha autorizada'
                              : 'Pendiente',
                          icon: s.autorizadoCosecha
                              ? Icons.verified_outlined
                              : Icons.schedule_outlined,
                          tone: s.autorizadoCosecha
                              ? StatusTone.ok
                              : StatusTone.warning,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${s.gradosBrix.toStringAsFixed(1)} °Brix • pH ${s.ph.toStringAsFixed(2)} • Acidez ${s.acidezTotalGl.toStringAsFixed(1)} g/L',
                      style: AppTypography.labelLg.copyWith(
                        color: AppColors.primaryDeep,
                        fontFeatures: AppTypography.tabularNumbers,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${s.estadoSanitario} • ${DateFormat('dd/MM/yyyy HH:mm').format(s.fechaMuestreo.toLocal())}',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontFeatures: AppTypography.tabularNumbers,
                      ),
                    ),
                    if (s.observaciones != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(s.observaciones!, style: AppTypography.bodySm),
                    ],
                    if (linkedSampleIds.contains(s.id) || isChief) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (linkedSampleIds.contains(s.id))
                            const StatusChip(
                              label: 'Vinculado a RB 06',
                              icon: Icons.link,
                              tone: StatusTone.tertiary,
                              compact: true,
                            ),
                          if (isChief)
                            TextButton.icon(
                              onPressed: () => onToggleAuthorize(s),
                              icon: Icon(
                                s.autorizadoCosecha
                                    ? Icons.cancel_outlined
                                    : Icons.verified_outlined,
                              ),
                              label: Text(
                                s.autorizadoCosecha
                                    ? 'Revocar autorización'
                                    : 'Autorizar cosecha',
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ActiveReceptionSection extends StatelessWidget {
  const _ActiveReceptionSection({
    required this.active,
    this.maturityNote,
    required this.weighings,
    required this.pesoCtrl,
    required this.unidadesCtrl,
    required this.taraCustomCtrl,
    required this.errorMessage,
    required this.isBusy,
    required this.onAddWeighing,
    required this.onCloseAndEncubar,
  });

  final GrapeReception active;
  final String? maturityNote;
  final List<ReceptionWeighing> weighings;
  final TextEditingController pesoCtrl;
  final TextEditingController unidadesCtrl;
  final TextEditingController taraCustomCtrl;
  final String? errorMessage;
  final bool isBusy;
  final VoidCallback onAddWeighing;
  final ValueChanged<int> onCloseAndEncubar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.primaryDeep,
            borderRadius: BorderRadius.circular(AppRadii.card),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'RB 06 ACTIVA • ${active.variedadUva}',
                style: AppTypography.labelMd.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: AppSpacing.xs),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  '${active.pesoNetoTotalKg.toStringAsFixed(2)} kg',
                  style: AppTypography.displayMetric.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${weighings.length} pesadas • ${active.cantidadUnidadesTotales} unidades • ${active.modoPesaje}',
                style: AppTypography.bodySm.copyWith(
                  color: Colors.white70,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
              if (maturityNote != null) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  maturityNote!,
                  style: AppTypography.labelSm.copyWith(color: Colors.white),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: pesoCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onSubmitted: (_) => onAddWeighing(),
                        decoration: InputDecoration(
                          labelText: active.modoPesaje == 'BALANZA_TARADA_NETO'
                              ? 'Peso Neto (kg)'
                              : 'Peso Bruto (kg)',
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutter),
                    Expanded(
                      child: TextField(
                        controller: unidadesCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Uds'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutter),
                    Expanded(
                      child: TextField(
                        controller: taraCustomCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(labelText: 'Tara kg'),
                      ),
                    ),
                  ],
                ),
                if (errorMessage != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    errorMessage!,
                    style: AppTypography.labelMd.copyWith(
                      color: AppColors.statusCritical,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: isBusy ? null : onAddWeighing,
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text('Agregar Pesada'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutter),
                    OutlinedButton.icon(
                      onPressed: isBusy
                          ? null
                          : () => onCloseAndEncubar(weighings.length),
                      icon: const Icon(Icons.check),
                      label: const Text('Encubar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...weighings.map(
          (p) => Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.primaryFixed,
                child: Text(
                  '#${p.numeroPesada}',
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.onPrimaryFixed,
                    fontFeatures: AppTypography.tabularNumbers,
                  ),
                ),
              ),
              title: Text(
                '${p.pesoNetoKg.toStringAsFixed(2)} kg netos',
                style: AppTypography.labelLg.copyWith(
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
              subtitle: Text(
                'Bruto: ${p.pesoBrutoKg.toStringAsFixed(2)} kg | Tara: ${p.taraAplicadaKg.toStringAsFixed(2)} kg | ${p.unidadesEnPesada} uds',
                style: AppTypography.bodySm.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontFeatures: AppTypography.tabularNumbers,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
