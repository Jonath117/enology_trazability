import 'package:dio/dio.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:enology_mobile/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:enology_mobile/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:enology_mobile/features/sync/domain/entities/sync_result.dart';
import 'package:enology_mobile/features/sync/domain/repositories/sync_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final syncRepositoryProvider = Provider<SyncRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return SyncRepositoryImpl(
    SyncLocalDatasource(db),
    SyncRemoteDatasource(),
  );
});

final syncPendingCountProvider = StreamProvider<int>((ref) {
  return ref.watch(syncRepositoryProvider).watchPendingOutboxCount();
});

final syncViewModelProvider = NotifierProvider<SyncViewModel, SyncViewState>(
  SyncViewModel.new,
);

class SyncViewModel extends Notifier<SyncViewState> {
  @override
  SyncViewState build() => const SyncViewState();

  Future<SyncResult?> syncNow() async {
    if (state.isSyncing) return null;

    final auth = ref.read(authProvider);
    if (auth.isOfflineMode) {
      state = state.copyWith(
        errorMessage: 'Desactiva el modo Offline para sincronizar con la API.',
      );
      return null;
    }

    final token = await ref.read(authServiceProvider).readAccessToken();
    if (token == null || token.isEmpty) {
      state = state.copyWith(
        errorMessage:
            'Inicia sesión en modo Online para obtener un JWT antes de sincronizar.',
      );
      return null;
    }

    state = state.copyWith(isSyncing: true, clearError: true);
    try {
      final result = await ref.read(syncRepositoryProvider).synchronize(
            apiBaseUrl: auth.apiBaseUrl,
            accessToken: token,
          );
      state = state.copyWith(
        isSyncing: false,
        lastResult: result,
        clearError: true,
      );
      return result;
    } on DioException catch (e) {
      final detail = e.response?.statusCode == 401
          ? 'Sesión JWT expirada; vuelve a iniciar sesión online.'
          : 'No se pudo conectar al servidor (${e.message ?? 'error de red'}).';
      state = state.copyWith(isSyncing: false, errorMessage: detail);
      return null;
    } catch (e) {
      state = state.copyWith(
        isSyncing: false,
        errorMessage: 'Error al sincronizar: $e',
      );
      return null;
    }
  }
}
