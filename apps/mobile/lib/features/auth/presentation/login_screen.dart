import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/data/auth_service.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController(text: 'enologo@uvairenda.bo');
  final _passwordController = TextEditingController(text: AuthService.demoPassword);
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _fillDemoUser(String email) {
    _emailController.text = email;
    _passwordController.text = AuthService.demoPassword;
  }

  Future<void> _submit() async {
    await ref.read(authProvider.notifier).login(
          _emailController.text,
          _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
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
                            borderRadius: BorderRadius.circular(AppRadii.card),
                          ),
                          child: const Icon(
                            Icons.wine_bar_rounded,
                            size: 28,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Control Enológico Uvairenda',
                        textAlign: TextAlign.center,
                        style: AppTypography.headlineLg.copyWith(
                          color: AppColors.primaryDeep,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Arquitectura Móvil Offline-First & Edge Computing',
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyMd.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Simular Modo Sin Red (Offline-First)',
                          style: AppTypography.labelLg,
                        ),
                        subtitle: Text(
                          auth.isOfflineMode
                              ? 'Autentica directo contra SQLite WAL local'
                              : 'Intenta validar contra API .NET y respalda en SQLite',
                          style: AppTypography.bodySm.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        value: auth.isOfflineMode,
                        onChanged: (v) =>
                            ref.read(authProvider.notifier).toggleOfflineMode(v),
                      ),
                      const Divider(height: AppSpacing.lg),
                      Text(
                        'Acceso rápido de demostración:',
                        style: AppTypography.labelLg.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          ActionChip(
                            avatar: const Icon(
                              Icons.verified_user,
                              size: 18,
                              color: AppColors.primary,
                            ),
                            label: const Text('Enóloga Jefe'),
                            onPressed: () => _fillDemoUser('enologo@uvairenda.bo'),
                          ),
                          ActionChip(
                            avatar: const Icon(
                              Icons.engineering,
                              size: 18,
                              color: AppColors.onSurfaceVariant,
                            ),
                            label: const Text('Operario Planta'),
                            onPressed: () => _fillDemoUser('operario@uvairenda.bo'),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          labelText: 'Correo institucional',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        onSubmitted: (_) => _submit(),
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                      ),
                      if (auth.errorMessage != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.statusCritical
                                .withValues(alpha: 0.10),
                            borderRadius:
                                BorderRadius.circular(AppRadii.control),
                            border: Border.all(
                              color: AppColors.statusCritical
                                  .withValues(alpha: 0.30),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                size: 18,
                                color: AppColors.statusCritical,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(
                                child: Text(
                                  auth.errorMessage!,
                                  style: AppTypography.labelMd.copyWith(
                                    color: AppColors.statusCritical,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: AppSpacing.lg),
                      FilledButton.icon(
                        onPressed: auth.isLoading ? null : _submit,
                        icon: auth.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.login),
                        label: Text(
                          auth.isLoading ? 'Validando...' : 'Iniciar sesión',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
