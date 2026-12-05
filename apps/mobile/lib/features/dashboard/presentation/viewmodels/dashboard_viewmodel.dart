import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:enology_mobile/features/dashboard/domain/entities/dashboard_models.dart';
import 'package:enology_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(ref.watch(appDatabaseProvider));
});

final activeLotsCountProvider = StreamProvider<int>((ref) {
  return ref.watch(dashboardRepositoryProvider).watchActiveLotsCount();
});

final pendingAlertsProvider = StreamProvider<List<ActiveAlertItem>>((ref) {
  return ref.watch(dashboardRepositoryProvider).watchPendingAlerts();
});

final dashboardViewModelProvider =
    NotifierProvider<DashboardViewModel, bool>(DashboardViewModel.new);

class DashboardViewModel extends Notifier<bool> {
  @override
  bool build() => false;

  Future<void> markAlertAttended(String alertId) async {
    state = true;
    try {
      await ref.read(dashboardRepositoryProvider).markAlertAttended(alertId);
    } finally {
      state = false;
    }
  }
}
