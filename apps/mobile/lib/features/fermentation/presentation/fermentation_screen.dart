import 'dart:math' as math;

import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/core/widgets/status_chip.dart';
import 'package:enology_mobile/features/fermentation/domain/entities/fermentation_models.dart';
import 'package:enology_mobile/features/fermentation/domain/fermentation_rule_engine.dart';
import 'package:enology_mobile/features/fermentation/presentation/viewmodels/fermentation_viewmodel.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class FermentationScreen extends ConsumerStatefulWidget {
  const FermentationScreen({super.key});

  @override
  ConsumerState<FermentationScreen> createState() => _FermentationScreenState();
}

class _FermentationScreenState extends ConsumerState<FermentationScreen> {
  String? _selectedLoteId;
  final _tempCtrl = TextEditingController(text: '29.2');
  final _densCtrl = TextEditingController(text: '1037');
  final _obsCtrl = TextEditingController();
  bool _frioActivado = true;
  DateTime? _retroDate;

  @override
  void dispose() {
    _tempCtrl.dispose();
    _densCtrl.dispose();
    _obsCtrl.dispose();
    super.dispose();
  }

  /// Normaliza temperatura [0..45 °C] sobre el rango de densidad [985..1150 g/L] para eje dual.
  static double _tempToChartY(double tempC) {
    return 985.0 + (tempC / 45.0) * (1150.0 - 985.0);
  }

  static double _chartYToTemp(double y) {
    return ((y - 985.0) / (1150.0 - 985.0)) * 45.0;
  }

  Future<void> _submitMeasurement(
    FermentationLot lot,
    FermentationProfile profile,
    List<FermentationReading> existing,
  ) async {
    final vm = ref.read(fermentationViewModelProvider.notifier);
    vm.setFormError(null);

    final temp = double.tryParse(_tempCtrl.text.replaceAll(',', '.'));
    final dens = double.tryParse(_densCtrl.text.replaceAll(',', '.'));
    if (temp == null || dens == null) {
      vm.setFormError(
        'Ingresa valores numéricos válidos de temperatura y densidad.',
      );
      return;
    }

    final hardError = FermentationRuleEngine.validateHardConstraints(
      temperaturaC: temp,
      densidadGl: dens,
    );
    if (hardError != null) {
      vm.setFormError(hardError);
      return;
    }

    final sorted = [...existing]
      ..sort((a, b) => b.fechaMedicion.compareTo(a.fechaMedicion));
    final prevDensity = sorted.isNotEmpty ? sorted.first.densidadGl : null;

    if (FermentationRuleEngine.isDensityIncreaseWarning(
      newDensityGl: dens,
      previousDensityGl: prevDensity,
    )) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Verificación de Densidad'),
          content: Text(
            'La densidad ingresada (${dens.toStringAsFixed(1)} g/L) es mayor a la anterior (${prevDensity!.toStringAsFixed(1)} g/L). ¿Deseas guardarla igualmente?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Corregir'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Confirmar'),
            ),
          ],
        ),
      );
      if (confirm != true) return;
    }

    final fechaMedicionUtc = (_retroDate ?? DateTime.now()).toUtc();
    final saved = await vm.submitMeasurement(
      lot: lot,
      profile: profile,
      existingReadings: existing,
      temperaturaC: temp,
      densidadGl: dens,
      frioActivado: _frioActivado,
      fechaMedicionUtc: fechaMedicionUtc,
      observaciones: _obsCtrl.text,
    );

    if (saved && mounted) {
      setState(() => _retroDate = null);
      _obsCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final lotsAsync = ref.watch(fermentationLotsProvider);
    final vmState = ref.watch(fermentationViewModelProvider);

    return lotsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error al cargar lotes: $err')),
      data: (lots) {
        if (lots.isEmpty) {
          return const Center(
            child: Text('No hay lotes de vino registrados aún.'),
          );
        }

        final selectedLot = lots.firstWhere(
          (l) => l.id == _selectedLoteId,
          orElse: () => lots.first,
        );

        final profileAsync = ref.watch(
          fermentationProfileProvider(selectedLot.parametroFermentacionId),
        );
        final readingsAsync = ref.watch(
          fermentationReadingsProvider(selectedLot.id),
        );
        final alertsAsync = ref.watch(
          fermentationAlertsProvider(selectedLot.id),
        );

        return profileAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) =>
              Center(child: Text('Error al cargar perfil térmico: $err')),
          data: (profile) {
            if (profile == null) {
              return const Center(
                child: Text('Perfil de fermentación no encontrado.'),
              );
            }

            final readings =
                readingsAsync.value ?? const <FermentationReading>[];
            final lotAlerts =
                alertsAsync.value ?? const <OperationalAlertItem>[];
            final pendingAlertsCount =
                lotAlerts.where((a) => !a.atendida).length;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DropdownButtonFormField<String>(
                  initialValue: selectedLot.id,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Lote de Vino en Control',
                    prefixIcon: Icon(Icons.wine_bar),
                  ),
                  items: lots
                      .map(
                        (l) => DropdownMenuItem(
                          value: l.id,
                          child: Text(
                            '${l.codigoLote} • ${l.variedadUva} (${l.volumenActualLitros.toStringAsFixed(0)} L)',
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedLoteId = v),
                ),
                const SizedBox(height: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(AppRadii.control),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    'Perfil: ${profile.nombrePerfil} • Rango seguro: ${profile.tempMinC.toStringAsFixed(1)}–${profile.tempMaxC.toStringAsFixed(1)} °C',
                    style: AppTypography.labelMd.copyWith(
                      color: AppColors.primaryDeep,
                      fontFeatures: AppTypography.tabularNumbers,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _BivariateChartCard(
                  readings: readings,
                  profile: profile,
                  tempToY: _tempToChartY,
                  yToTemp: _chartYToTemp,
                ),
                if (lotAlerts.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.notifications_active_outlined,
                        color: AppTheme.winePrimary,
                        size: 20,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Alertas Operativas del Lote ($pendingAlertsCount pendientes)',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...lotAlerts.map(
                    (a) => _LotAlertCard(
                      alert: a,
                      onResolve: a.atendida
                          ? null
                          : () async {
                              final ok = await ref
                                  .read(fermentationViewModelProvider.notifier)
                                  .resolveAlert(a.id);
                              if (ok && context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Alerta marcada como atendida (pendiente de sync).',
                                    ),
                                  ),
                                );
                              }
                            },
                    ),
                  ),
                ],
                if (vmState.lastTriggeredAlerts.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ...vmState.lastTriggeredAlerts.map(
                    (a) => Card(
                      color: AppTheme.statusCritical.withValues(alpha: 0.12),
                      child: ListTile(
                        leading: const Icon(
                          Icons.notification_important,
                          color: AppTheme.statusCritical,
                        ),
                        title: Text(
                          'Alerta Edge (< 20 ms): ${a.tipoAlerta}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.statusCritical,
                          ),
                        ),
                        subtitle: Text('${a.mensaje}\n${a.accionSugerida}'),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Nueva Medición de Fermentación',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _tempCtrl,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Temp (°C)',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: _densCtrl,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'Densidad (g/L)',
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Camisa de Frío Activa (S/Frío)'),
                          value: _frioActivado,
                          onChanged: (v) => setState(() => _frioActivado = v),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: _retroDate ?? DateTime.now(),
                                    firstDate: DateTime(2025),
                                    lastDate: DateTime.now(),
                                  );
                                  if (picked != null && context.mounted) {
                                    final time = await showTimePicker(
                                      context: context,
                                      initialTime: TimeOfDay.now(),
                                    );
                                    setState(() {
                                      _retroDate = DateTime(
                                        picked.year,
                                        picked.month,
                                        picked.day,
                                        time?.hour ?? 9,
                                        time?.minute ?? 0,
                                      );
                                    });
                                  }
                                },
                                icon: const Icon(Icons.history),
                                label: Text(
                                  _retroDate == null
                                      ? 'Fecha: Ahora'
                                      : DateFormat('dd/MM HH:mm')
                                          .format(_retroDate!),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _obsCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Observaciones (opcional)',
                          ),
                        ),
                        if (vmState.formError != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            vmState.formError!,
                            style: const TextStyle(
                              color: AppTheme.statusCritical,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: vmState.isSaving
                              ? null
                              : () => _submitMeasurement(
                                    selectedLot,
                                    profile,
                                    readings,
                                  ),
                          icon: const Icon(Icons.save_alt),
                          label: const Text('Guardar y Evaluar Reglas Edge'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Historial cronológico (${readings.length} lecturas)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                ...readings.reversed.map(
                  (m) => Card(
                    child: ListTile(
                      leading: Icon(
                        m.frioActivado ? Icons.ac_unit : Icons.thermostat,
                        color: m.temperaturaC > profile.tempMaxC
                            ? AppTheme.statusCritical
                            : AppTheme.winePrimary,
                      ),
                      title: Text(
                        'D: ${m.densidadGl.toStringAsFixed(1)} g/L  |  T: ${m.temperaturaC.toStringAsFixed(1)} °C',
                        style: AppTypography.labelLg.copyWith(
                          fontFeatures: AppTypography.tabularNumbers,
                        ),
                      ),
                      subtitle: Text(
                        '${DateFormat('dd/MM/yyyy HH:mm').format(m.fechaMedicion.toLocal())}${m.observaciones != null ? ' • ${m.observaciones}' : ''}',
                        style: AppTypography.bodySm.copyWith(
                          color: AppColors.onSurfaceVariant,
                          fontFeatures: AppTypography.tabularNumbers,
                        ),
                      ),
                      trailing: m.frioActivado
                          ? const StatusChip(
                              label: 'S/Frío',
                              icon: Icons.ac_unit,
                              tone: StatusTone.pendingSync,
                              compact: true,
                            )
                          : null,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _LotAlertCard extends StatelessWidget {
  const _LotAlertCard({
    required this.alert,
    this.onResolve,
  });

  final OperationalAlertItem alert;
  final VoidCallback? onResolve;

  @override
  Widget build(BuildContext context) {
    final isResolved = alert.atendida;
    final isCritical = alert.severidad == 'CRITICA';
    final accentColor = isResolved
        ? AppTheme.statusOk
        : (isCritical ? AppTheme.statusCritical : AppTheme.statusWarning);

    return Card(
      color: isResolved ? null : accentColor.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.card),
        side: BorderSide(
          color: isResolved
              ? AppColors.border
              : accentColor.withValues(alpha: 0.35),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  isResolved
                      ? Icons.check_circle_outline
                      : Icons.warning_amber_rounded,
                  color: accentColor,
                  size: 20,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    '${alert.tipoAlerta} • ${alert.severidad}',
                    style: AppTypography.labelLg.copyWith(color: accentColor),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                StatusChip(
                  label: isResolved ? 'Atendida' : 'Pendiente',
                  tone: isResolved
                      ? StatusTone.ok
                      : (isCritical ? StatusTone.critical : StatusTone.warning),
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(alert.mensaje, style: AppTypography.bodyMd),
            const SizedBox(height: 2),
            Text(
              'Acción: ${alert.accionSugerida}',
              style: AppTypography.bodySm.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            if (!isResolved && onResolve != null) ...[
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: onResolve,
                  icon: const Icon(Icons.task_alt),
                  label: const Text('Marcar atendida'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BivariateChartCard extends StatelessWidget {
  const _BivariateChartCard({
    required this.readings,
    required this.profile,
    required this.tempToY,
    required this.yToTemp,
  });

  final List<FermentationReading> readings;
  final FermentationProfile profile;
  final double Function(double) tempToY;
  final double Function(double) yToTemp;

  @override
  Widget build(BuildContext context) {
    final densitySpots = <FlSpot>[];
    final tempSpots = <FlSpot>[];

    for (var i = 0; i < readings.length; i++) {
      densitySpots.add(FlSpot(i.toDouble(), readings[i].densidadGl));
      tempSpots.add(FlSpot(i.toDouble(), tempToY(readings[i].temperaturaC)));
    }

    final sameDay = readings.length > 1 &&
        readings.every((r) {
          final first = readings.first.fechaMedicion.toLocal();
          final current = r.fechaMedicion.toLocal();
          return first.year == current.year &&
              first.month == current.month &&
              first.day == current.day;
        });
    final step = readings.length <= 6 ? 1 : 2;
    final dotRadius = readings.length > 10 ? 3.0 : 4.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Curva Bivariada Offline (Densidad vs. Temperatura)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 14,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 10, color: AppTheme.winePrimary),
                    SizedBox(width: 4),
                    Text('Densidad (g/L)', style: TextStyle(fontSize: 12)),
                  ],
                ),
                const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.circle, size: 10, color: AppTheme.statusWarning),
                    SizedBox(width: 4),
                    Text('Temperatura (°C)', style: TextStyle(fontSize: 12)),
                  ],
                ),
                if (sameDay)
                  Text(
                    'Fecha: ${DateFormat('dd/MM/yyyy').format(readings.first.fechaMedicion.toLocal())}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.winePrimary,
                    ),
                  ),
              ],
            ),
            if (readings.length > 6) ...[
              const SizedBox(height: 4),
              Text(
                'Desliza horizontalmente para ver todas las lecturas',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
              ),
            ],
            const SizedBox(height: 12),
            if (readings.isEmpty)
              const SizedBox(
                height: 220,
                child: Center(child: Text('Sin mediciones para graficar.')),
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final chartWidth = readings.length <= 6
                      ? constraints.maxWidth
                      : math.max(constraints.maxWidth, readings.length * 46.0);

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: SizedBox(
                        width: chartWidth,
                        height: 220,
                        child: LineChart(
                          LineChartData(
                            minY: 985,
                            maxY: 1150,
                            gridData: FlGridData(
                              show: true,
                              getDrawingHorizontalLine: (_) => const FlLine(
                                color: AppColors.border,
                                strokeWidth: 1,
                              ),
                              getDrawingVerticalLine: (_) => const FlLine(
                                color: AppColors.border,
                                strokeWidth: 1,
                              ),
                            ),
                            lineTouchData: LineTouchData(
                              touchTooltipData: LineTouchTooltipData(
                                getTooltipColor: (_) => AppColors.inverseSurface,
                                getTooltipItems: (touchedSpots) {
                                  return touchedSpots.map((spot) {
                                    final idx = spot.spotIndex;
                                    if (idx < 0 || idx >= readings.length) {
                                      return null;
                                    }
                                    final r = readings[idx];
                                    if (spot.barIndex == 0) {
                                      return LineTooltipItem(
                                        '${DateFormat('dd/MM HH:mm').format(r.fechaMedicion.toLocal())}\nD: ${r.densidadGl.toStringAsFixed(1)} g/L',
                                        const TextStyle(
                                          color: AppColors.inverseOnSurface,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          fontFeatures:
                                              AppTypography.tabularNumbers,
                                        ),
                                      );
                                    }
                                    return LineTooltipItem(
                                      'T: ${r.temperaturaC.toStringAsFixed(1)} °C',
                                      const TextStyle(
                                        color: Color(0xFFFCD34D),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        fontFeatures:
                                            AppTypography.tabularNumbers,
                                      ),
                                    );
                                  }).toList();
                                },
                              ),
                            ),
                            extraLinesData: ExtraLinesData(
                              horizontalLines: [
                                HorizontalLine(
                                  y: tempToY(profile.tempMaxC),
                                  color: AppColors.statusCritical
                                      .withValues(alpha: 0.7),
                                  strokeWidth: 1.5,
                                  dashArray: [6, 4],
                                  label: HorizontalLineLabel(
                                    show: true,
                                    alignment: Alignment.topLeft,
                                    labelResolver: (_) =>
                                        'T. Máx ${profile.tempMaxC.toStringAsFixed(0)}°C',
                                  ),
                                ),
                                HorizontalLine(
                                  y: tempToY(profile.tempMinC),
                                  color: AppColors.statusOffline
                                      .withValues(alpha: 0.6),
                                  strokeWidth: 1.5,
                                  dashArray: [6, 4],
                                ),
                              ],
                            ),
                            titlesData: FlTitlesData(
                              topTitles: const AxisTitles(
                                sideTitles: SideTitles(showTitles: false),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 44,
                                  interval: 30,
                                  getTitlesWidget: (val, meta) {
                                    if ((val != meta.min &&
                                            (val - meta.min).abs() < 12) ||
                                        (val != meta.max &&
                                            (meta.max - val).abs() < 12)) {
                                      return const SizedBox.shrink();
                                    }
                                    return SideTitleWidget(
                                      meta: meta,
                                      child: Text(
                                        val.toInt().toString(),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: AppColors.onSurfaceVariant,
                                          fontFeatures:
                                              AppTypography.tabularNumbers,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              rightTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 38,
                                  interval: 30,
                                  getTitlesWidget: (val, meta) {
                                    if ((val != meta.min &&
                                            (val - meta.min).abs() < 12) ||
                                        (val != meta.max &&
                                            (meta.max - val).abs() < 12)) {
                                      return const SizedBox.shrink();
                                    }
                                    return SideTitleWidget(
                                      meta: meta,
                                      child: Text(
                                        '${yToTemp(val).toStringAsFixed(0)}°',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: AppColors.statusWarning,
                                          fontFeatures:
                                              AppTypography.tabularNumbers,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              bottomTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 28,
                                  interval: 1,
                                  getTitlesWidget: (val, meta) {
                                    final idx = val.toInt();
                                    if (idx < 0 || idx >= readings.length) {
                                      return const SizedBox.shrink();
                                    }
                                    final isVisible = idx == 0 ||
                                        idx == readings.length - 1 ||
                                        (idx % step == 0 &&
                                            (readings.length - 1 - idx) >=
                                                step);
                                    if (!isVisible) {
                                      return const SizedBox.shrink();
                                    }
                                    final dt =
                                        readings[idx].fechaMedicion.toLocal();
                                    return SideTitleWidget(
                                      meta: meta,
                                      child: Text(
                                        DateFormat(sameDay ? 'HH:mm' : 'dd/MM')
                                            .format(dt),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          color: AppColors.onSurfaceVariant,
                                          fontFeatures:
                                              AppTypography.tabularNumbers,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            lineBarsData: [
                              LineChartBarData(
                                spots: densitySpots,
                                isCurved: true,
                                color: AppTheme.winePrimary,
                                barWidth: 3,
                                dotData: FlDotData(
                                  show: true,
                                  getDotPainter: (spot, percent, barData, idx) =>
                                      FlDotCirclePainter(
                                    radius: dotRadius,
                                    color:
                                        barData.color ?? AppTheme.winePrimary,
                                    strokeWidth: 1.0,
                                    strokeColor: Colors.white,
                                  ),
                                ),
                              ),
                              LineChartBarData(
                                spots: tempSpots,
                                isCurved: true,
                                color: AppTheme.statusWarning,
                                barWidth: 3,
                                dotData: FlDotData(
                                  show: true,
                                  getDotPainter: (spot, percent, barData, idx) =>
                                      FlDotCirclePainter(
                                    radius: dotRadius,
                                    color:
                                        barData.color ?? AppTheme.statusWarning,
                                    strokeWidth: 1.0,
                                    strokeColor: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
