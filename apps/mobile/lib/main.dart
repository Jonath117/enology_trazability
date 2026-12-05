import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/auth/presentation/login_screen.dart';
import 'package:enology_mobile/features/dashboard/presentation/home_shell_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: EnologyApp()));
}

class EnologyApp extends ConsumerWidget {
  const EnologyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider.select((s) => s.currentUser));

    return MaterialApp(
      title: 'Trazabilidad Enológica',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: user == null ? const LoginScreen() : const HomeShellScreen(),
    );
  }
}
