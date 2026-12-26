import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/core/widgets/metric_tile.dart';
import 'package:enology_mobile/core/widgets/offline_sync_banner.dart';
import 'package:enology_mobile/core/widgets/status_chip.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/presentation/catalogs_screen.dart';
import 'package:enology_mobile/features/dashboard/domain/entities/dashboard_models.dart';
import 'package:enology_mobile/features/dashboard/presentation/viewmodels/dashboard_viewmodel.dart';
import 'package:enology_mobile/features/fermentation/presentation/fermentation_screen.dart';
import 'package:enology_mobile/features/reception/presentation/reception_screen.dart';
import 'package:enology_mobile/features/sync/presentation/viewmodels/sync_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class HomeShellScreen extends ConsumerStatefulWidget {
  const HomeShellScreen({super.key});

  @override
  ConsumerState<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends ConsumerState<HomeShellScreen> {
  int _selectedIndex = 0;

  Future<void> _handleSyncPressed() async {
    await ref.read(syncViewModelProvider.notifier).syncNow();
    if (!mounted) return;
    final syncState = ref.read(syncViewModelProvider);
    final result = syncState.lastResult;
    var msg = syncState.errorMessage ?? result?.message;
    if (syncState.errorMessage == null &&
        result != null &&
        result.rejectedDetails.isNotEmpty) {
      final first = result.rejectedDetails.first;
      msg = '${result.message}. ${first.entityName}: ${first.reason}';
    }
    if (msg != null && msg.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final syncState = ref.watch(syncViewModelProvider);
    final pendingAsync = ref.watch(syncPendingCountProvider);
    final pendingCount = pendingAsync.value ?? 0;

    final pages = [
      _DashboardTab(onNavigateTab: (i) => setState(() => _selectedIndex = i)),
      const ReceptionScreen(),
      const FermentationScreen(),
      const CatalogsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.md,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bodega Uvairenda',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            Text(
              '${auth.currentUser?.nombre ?? ''} (${auth.currentUser?.rol ?? ''})',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadii.control),
              onTap: () => ref
                  .read(authProvider.notifier)
                  .toggleOfflineMode(!auth.isOfflineMode),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Center(
                  child: StatusChip(
                    label: auth.isOfflineMode
                        ? 'Offline ($pendingCount)'
                        : 'Online ($pendingCount)',
                    icon: auth.isOfflineMode
                        ? Icons.cloud_off_outlined
                        : Icons.cloud_done_outlined,
                    tone: auth.isOfflineMode
                        ? StatusTone.offline
                        : StatusTone.ok,
                    compact: true,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Sincronizar ahora',
            onPressed: syncState.isSyncing ? null : _handleSyncPressed,
            icon: syncState.isSyncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
          ),
          IconButton(
            tooltip: 'Cerrar sesión',
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          OfflineSyncBanner(
            isOffline: auth.isOfflineMode,
            isSyncing: syncState.isSyncing,
            pendingCount: pendingCount,
            onTap: _handleSyncPressed,
          ),
          Expanded(
            child: IndexedStack(index: _selectedIndex, children: pages),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (i) => setState(() => _selectedIndex = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Panel',
            ),
            NavigationDestination(
              icon: Icon(Icons.scale_outlined),
              selectedIcon: Icon(Icons.scale),
              label: 'Recepción',
            ),
            NavigationDestination(
              icon: Icon(Icons.thermostat_outlined),
              selectedIcon: Icon(Icons.thermostat),
              label: 'Fermentación',
            ),
            NavigationDestination(
              icon: Icon(Icons.inventory_2_outlined),
              selectedIcon: Icon(Icons.inventory_2),
              label: 'Catálogos',
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardTab extends ConsumerWidget {
  const _DashboardTab({required this.onNavigateTab});

  final ValueChanged<int> onNavigateTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final syncState = ref.watch(syncViewModelProvider);
    final pendingCount = ref.watch(syncPendingCountProvider).value ?? 0;
    final activeLotsCount = ref.watch(activeLotsCountProvider).value ?? 0;
    final alerts =
        ref.watch(pendingAlertsProvider).value ?? const <ActiveAlertItem>[];

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.margin),
      children: [
        if (auth.statusMessage != null) ...[
          Card(
            margin: EdgeInsets.zero,
            color: AppColors.primary.withValues(alpha: 0.08),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.card),
              side: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.22),
              ),
            ),
            child: ListTile(
              leading: Icon(
                auth.isOfflineMode ? Icons.offline_pin : Icons.sync,
                color: AppColors.primary,
              ),
              title: Text(
                auth.statusMessage!,
                style: AppTypography.labelLg.copyWith(
                  color: AppColors.primaryDeep,
                ),
              ),
              subtitle: Text(
                'Persistencia transaccional SQLite WAL + sync_outbox activa',
                style: AppTypography.bodySm.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        Row(
          children: [
            Expanded(
              child: MetricTile(
                label: 'Lotes Activos',
                value: '$activeLotsCount',
                icon: Icons.water_drop_outlined,
                accentColor: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.gutter),
            Expanded(
              child: MetricTile(
                label: 'Alertas Edge',
                value: '${alerts.length}',
                icon: Icons.warning_amber_rounded,
                accentColor: alerts.isEmpty
                    ? AppColors.statusOk
                    : AppColors.statusCritical,
              ),
            ),
            const SizedBox(width: AppSpacing.gutter),
            Expanded(
              child: MetricTile(
                label: 'Cola Outbox',
                value: '$pendingCount',
                icon: Icons.upload_rounded,
                accentColor: pendingCount == 0
                    ? AppColors.statusOk
                    : AppColors.statusPendingSync,
              ),
            ),
          ],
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
                    Icon(
                      syncState.errorMessage != null
                          ? Icons.sync_problem
                          : Icons.cloud_sync_outlined,
                      color: syncState.errorMessage != null
                          ? AppColors.statusCritical
                          : AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        syncState.errorMessage ??
                            syncState.lastResult?.message ??
                            (pendingCount == 0
                                ? 'Cola Outbox al día con PostgreSQL'
                                : '$pendingCount cambio(s) locales listos para sincronizar'),
                        style: AppTypography.bodyMd.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (syncState.lastResult != null &&
                    syncState.lastResult!.rejectedDetails.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.statusCritical.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(AppRadii.control),
                      border: Border.all(
                        color: AppColors.statusCritical.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Detalle de rechazos:',
                          style: AppTypography.labelMd.copyWith(
                            color: AppColors.statusCritical,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        ...syncState.lastResult!.rejectedDetails
                            .take(5)
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Text(
                                  '• ${item.entityName}: ${item.reason} (${item.code})',
                                  style: AppTypography.bodySm,
                                ),
                              ),
                            ),
                        if (syncState.lastResult!.rejectedDetails.length > 5)
                          Text(
                            '+ ${syncState.lastResult!.rejectedDetails.length - 5} rechazo(s) más',
                            style: AppTypography.labelSm.copyWith(
                              color: AppColors.statusCritical,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                FilledButton.icon(
                  onPressed: syncState.isSyncing
                      ? null
                      : () =>
                            ref.read(syncViewModelProvider.notifier).syncNow(),
                  icon: const Icon(Icons.sync),
                  label: Text(
                    syncState.isSyncing
                        ? 'Sincronizando...'
                        : 'Sincronizar Outbox ($pendingCount)',
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Accesos rápidos de bodega',
          style: AppTypography.headlineSm.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => onNavigateTab(1),
                icon: const Icon(Icons.scale),
                label: const Text('Pesaje RB 06'),
              ),
            ),
            const SizedBox(width: AppSpacing.gutter),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => onNavigateTab(2),
                icon: const Icon(Icons.show_chart),
                label: const Text('Curva Edge'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Alertas operativas activas (Edge)',
          style: AppTypography.headlineSm.copyWith(color: AppColors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (alerts.isEmpty)
          const Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Icon(Icons.check_circle, color: AppColors.statusOk),
              title: Text('Sin alertas activas'),
              subtitle: Text('Todos los tanques operan dentro de rango.'),
            ),
          )
        else
          ...alerts.map((a) {
            final isCritical = a.severidad == 'CRITICA';
            final accent = isCritical
                ? AppColors.statusCritical
                : AppColors.statusWarning;
            return Card(
              color: accent.withValues(alpha: 0.10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadii.card),
                side: BorderSide(color: accent.withValues(alpha: 0.35)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.warning_rounded, color: accent, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            a.tipoAlerta,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelLg.copyWith(
                              color: accent,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        StatusChip(
                          label: a.severidad,
                          tone: isCritical
                              ? StatusTone.critical
                              : StatusTone.warning,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      DateFormat('dd/MM HH:mm')
                          .format(a.fechaGeneracion.toLocal()),
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontFeatures: AppTypography.tabularNumbers,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(a.mensaje, style: AppTypography.bodyMd),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Acción: ${a.accionSugerida}',
                      style: AppTypography.labelLg.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => ref
                            .read(dashboardViewModelProvider.notifier)
                            .markAlertAttended(a.id),
                        icon: const Icon(Icons.done_all),
                        label: const Text('Marcar atendida'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
