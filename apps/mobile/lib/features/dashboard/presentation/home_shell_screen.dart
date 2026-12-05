import 'package:drift/drift.dart' hide Column;
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/presentation/catalogs_screen.dart';
import 'package:enology_mobile/features/fermentation/presentation/fermentation_screen.dart';
import 'package:enology_mobile/features/reception/presentation/reception_screen.dart';
import 'package:enology_mobile/features/sync/presentation/viewmodels/sync_viewmodel.dart';
import 'package:flutter/material.dart';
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
    final msg = syncState.errorMessage ?? syncState.lastResult?.message;
    if (msg != null && msg.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg)),
      );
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
        titleSpacing: 12,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bodega Uvairenda',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              '${auth.currentUser?.nombre ?? ''} (${auth.currentUser?.rol ?? ''})',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: ActionChip(
              avatar: Icon(
                auth.isOfflineMode ? Icons.cloud_off : Icons.cloud_done,
                size: 16,
                color: auth.isOfflineMode
                    ? AppTheme.statusWarning
                    : AppTheme.statusOk,
              ),
              label: Text(
                auth.isOfflineMode ? 'Offline ($pendingCount)' : 'Online ($pendingCount)',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
              onPressed: () => ref
                  .read(authProvider.notifier)
                  .toggleOfflineMode(!auth.isOfflineMode),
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
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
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
    );
  }
}

class _DashboardTab extends ConsumerWidget {
  const _DashboardTab({required this.onNavigateTab});

  final ValueChanged<int> onNavigateTab;

  Future<void> _markAlertAttended(AppDatabase db, AlertaOperativaRow alert) async {
    final now = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.update(db.alertasOperativas)
            ..where((t) => t.id.equals(alert.id)))
          .write(
        AlertasOperativasCompanion(
          atendida: const Value(true),
          syncStatus: const Value('PENDING'),
          updatedAt: Value(now),
        ),
      );
      await enqueueOutbox(
        db,
        entidadNombre: 'alertas_operativas',
        entidadId: alert.id,
        operacion: 'UPDATE',
        payload: {'id': alert.id, 'atendida': true, 'updated_at': now.toIso8601String()},
      );
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(appDatabaseProvider);
    final auth = ref.watch(authProvider);
    final syncState = ref.watch(syncViewModelProvider);
    final pendingCount = ref.watch(syncPendingCountProvider).value ?? 0;

    final lotsStream = (db.select(db.lotesVino)
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
    final alertsStream = (db.select(db.alertasOperativas)
          ..where((t) => t.isDeleted.equals(false) & t.atendida.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.fechaGeneracion)]))
        .watch();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (auth.statusMessage != null)
          Card(
            color: AppTheme.winePrimary.withValues(alpha: 0.08),
            child: ListTile(
              leading: Icon(
                auth.isOfflineMode ? Icons.offline_pin : Icons.sync,
                color: AppTheme.winePrimary,
              ),
              title: Text(
                auth.statusMessage!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Persistencia transaccional SQLite WAL + sync_outbox activa',
              ),
            ),
          ),
        const SizedBox(height: 12),
        StreamBuilder<List<LoteVinoRow>>(
          stream: lotsStream,
          builder: (context, lotsSnap) {
            final lots = lotsSnap.data ?? const <LoteVinoRow>[];
            return StreamBuilder<List<AlertaOperativaRow>>(
              stream: alertsStream,
              builder: (context, alertsSnap) {
                final alerts = alertsSnap.data ?? const <AlertaOperativaRow>[];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _KpiCard(
                            label: 'Lotes Activos',
                            value: '${lots.length}',
                            icon: Icons.water_drop,
                            color: AppTheme.winePrimary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _KpiCard(
                            label: 'Alertas Edge',
                            value: '${alerts.length}',
                            icon: Icons.warning_amber_rounded,
                            color: alerts.isEmpty
                                ? AppTheme.statusOk
                                : AppTheme.statusCritical,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _KpiCard(
                            label: 'Cola Outbox',
                            value: '$pendingCount',
                            icon: Icons.upload_rounded,
                            color: pendingCount == 0
                                ? AppTheme.statusOk
                                : AppTheme.statusWarning,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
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
                                      ? AppTheme.statusCritical
                                      : AppTheme.winePrimary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    syncState.errorMessage ??
                                        syncState.lastResult?.message ??
                                        (pendingCount == 0
                                            ? 'Cola Outbox al día con PostgreSQL'
                                            : '$pendingCount cambio(s) locales listos para sincronizar'),
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            FilledButton.icon(
                              onPressed: syncState.isSyncing
                                  ? null
                                  : () => ref
                                      .read(syncViewModelProvider.notifier)
                                      .syncNow(),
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
                    const SizedBox(height: 16),
                    Text(
                      'Accesos rápidos de bodega',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => onNavigateTab(1),
                            icon: const Icon(Icons.scale),
                            label: const Text('Pesaje RB 06'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => onNavigateTab(2),
                            icon: const Icon(Icons.show_chart),
                            label: const Text('Curva Edge'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Alertas operativas activas (Edge)',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    if (alerts.isEmpty)
                      const Card(
                        child: ListTile(
                          leading: Icon(Icons.check_circle, color: AppTheme.statusOk),
                          title: Text('Sin alertas activas'),
                          subtitle: Text('Todos los tanques operan dentro de rango.'),
                        ),
                      )
                    else
                      ...alerts.map(
                        (a) => Card(
                          color: a.severidad == 'CRITICA'
                              ? AppTheme.statusCritical.withValues(alpha: 0.08)
                              : AppTheme.statusWarning.withValues(alpha: 0.1),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.warning_rounded,
                                      color: a.severidad == 'CRITICA'
                                          ? AppTheme.statusCritical
                                          : AppTheme.statusWarning,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        '${a.tipoAlerta} (${a.severidad})',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      DateFormat('dd/MM HH:mm')
                                          .format(a.fechaGeneracion.toLocal()),
                                      style: Theme.of(context).textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(a.mensaje),
                                const SizedBox(height: 4),
                                Text(
                                  'Acción: ${a.accionSugerida}',
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    onPressed: () => _markAlertAttended(db, a),
                                    icon: const Icon(Icons.done_all),
                                    label: const Text('Marcar atendida'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
