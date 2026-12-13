import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/auth/presentation/login_screen.dart';
import 'package:enology_mobile/features/dashboard/presentation/home_shell_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: EnologyApp()));
}

class EnologyApp extends ConsumerStatefulWidget {
  const EnologyApp({super.key});

  @override
  ConsumerState<EnologyApp> createState() => _EnologyAppState();
}

class _EnologyAppState extends ConsumerState<EnologyApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(authProvider.notifier).restoreSession();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider.select((s) => s.currentUser));

    return MaterialApp(
      title: 'Trazabilidad Enológica',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: user == null ? const LoginScreen() : const HomeShellScreen(),
    );
  }
}
