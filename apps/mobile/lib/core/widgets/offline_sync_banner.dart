import 'package:enology_mobile/core/theme/design_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Barra persistente de estado Offline/Sincronización bajo el AppBar (>= 36 dp).
/// Se oculta cuando el dispositivo está en línea y sin registros pendientes.
class OfflineSyncBanner extends StatelessWidget {
  const OfflineSyncBanner({
    super.key,
    required this.isOffline,
    required this.isSyncing,
    required this.pendingCount,
    this.onTap,
  });

  final bool isOffline;
  final bool isSyncing;
  final int pendingCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (!isOffline && !isSyncing && pendingCount <= 0) {
      return const SizedBox.shrink();
    }

    final Color bgColor;
    final Widget leading;
    final String message;

    if (isOffline) {
      bgColor = AppColors.statusOffline;
      leading = const Icon(
        Icons.cloud_off_outlined,
        size: 16,
        color: Colors.white,
      );
      message = pendingCount > 0
          ? 'Modo sin conexión · $pendingCount ${pendingCount == 1 ? 'registro pendiente' : 'registros pendientes'}'
          : 'Modo sin conexión · Guardado local SQLite WAL';
    } else if (isSyncing) {
      bgColor = AppColors.statusPendingSync;
      leading = const SizedBox(
        width: 14,
        height: 14,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      );
      message = 'Sincronizando cola local...';
    } else {
      bgColor = AppColors.statusPendingSync;
      leading = const Icon(Icons.sync, size: 16, color: Colors.white);
      message =
          '$pendingCount ${pendingCount == 1 ? 'registro pendiente' : 'registros pendientes'} de sincronizar';
    }

    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 36),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 6,
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelMd.copyWith(color: Colors.white),
              ),
            ),
            if (onTap != null && !isSyncing) ...[
              const SizedBox(width: AppSpacing.xs),
              const Icon(
                Icons.chevron_right,
                size: 16,
                color: Colors.white70,
              ),
            ],
          ],
        ),
      ),
    );

    return Material(
      color: bgColor,
      child: onTap != null && !isSyncing
          ? InkWell(onTap: onTap, child: content)
          : content,
    );
  }
}
