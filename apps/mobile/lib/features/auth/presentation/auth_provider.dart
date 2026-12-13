import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/features/auth/data/auth_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const String kDefaultApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:5000',
);

class AuthState {
  const AuthState({
    this.currentUser,
    this.isOfflineMode = true,
    this.isLoading = false,
    this.viaServer = false,
    this.statusMessage,
    this.errorMessage,
    this.apiBaseUrl = kDefaultApiBaseUrl,
  });

  final UsuarioRow? currentUser;
  final bool isOfflineMode;
  final bool isLoading;
  final bool viaServer;
  final String? statusMessage;
  final String? errorMessage;
  final String apiBaseUrl;

  bool get isChiefEnologist => currentUser?.rol == 'ENOLOGO_JEFE';

  bool get hasOnlineSession => !isOfflineMode && viaServer;

  AuthState copyWith({
    UsuarioRow? currentUser,
    bool clearUser = false,
    bool? isOfflineMode,
    bool? isLoading,
    bool? viaServer,
    String? statusMessage,
    String? errorMessage,
    bool clearError = false,
    String? apiBaseUrl,
  }) {
    return AuthState(
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
      isOfflineMode: isOfflineMode ?? this.isOfflineMode,
      isLoading: isLoading ?? this.isLoading,
      viaServer: viaServer ?? this.viaServer,
      statusMessage: statusMessage ?? this.statusMessage,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      apiBaseUrl: apiBaseUrl ?? this.apiBaseUrl,
    );
  }
}

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(
    ref.watch(appDatabaseProvider),
    ref.watch(demoSeedServiceProvider),
  );
});

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<void> login(String correo, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await ref.read(authServiceProvider).login(
            correo: correo,
            password: password,
            forceOffline: state.isOfflineMode,
            apiBaseUrl: state.apiBaseUrl,
          );
      state = state.copyWith(
        currentUser: result.user,
        viaServer: result.viaServer,
        statusMessage: result.statusMessage,
        isLoading: false,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void toggleOfflineMode(bool offline) {
    state = state.copyWith(
      isOfflineMode: offline,
      statusMessage: offline
          ? 'Modo Offline-First activo (escritura en SQLite WAL + Outbox)'
          : 'Modo Online activo (intenta API .NET al autenticar)',
    );
  }

  Future<void> restoreSession() async {
    final restored = await ref.read(authServiceProvider).restoreSavedSession();
    if (restored != null) {
      state = state.copyWith(
        currentUser: restored.user,
        viaServer: restored.viaServer,
        statusMessage: restored.statusMessage,
        clearError: true,
      );
    }
  }

  Future<void> logout() async {
    await ref.read(authServiceProvider).clearSecureSession();
    state = state.copyWith(clearUser: true, clearError: true, viaServer: false);
  }
}
