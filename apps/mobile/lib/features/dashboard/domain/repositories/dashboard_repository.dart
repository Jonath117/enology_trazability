import 'package:enology_mobile/features/dashboard/domain/entities/dashboard_models.dart';

abstract interface class DashboardRepository {
  Stream<int> watchActiveLotsCount();

  Stream<List<ActiveAlertItem>> watchPendingAlerts();

  Future<void> markAlertAttended(String alertId);
}
