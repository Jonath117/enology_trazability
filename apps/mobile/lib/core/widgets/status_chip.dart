import 'package:enology_mobile/core/theme/design_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Tonos semánticos para etiquetas de estado del sistema "Bodega Industrial".
enum StatusTone {
  ok,
  warning,
  critical,
  pendingSync,
  offline,
  primary,
  tertiary,
  neutral,
}

/// Etiqueta compacta de estado (28-32 dp, radio 8 dp, fondo tintado al 10%).
class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.icon,
    this.tone = StatusTone.neutral,
    this.compact = false,
  });

  final String label;
  final IconData? icon;
  final StatusTone tone;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      StatusTone.ok => AppColors.statusOk,
      StatusTone.warning => AppColors.statusWarning,
      StatusTone.critical => AppColors.statusCritical,
      StatusTone.pendingSync => AppColors.statusPendingSync,
      StatusTone.offline => AppColors.statusOffline,
      StatusTone.primary => AppColors.primary,
      StatusTone.tertiary => AppColors.tertiary,
      StatusTone.neutral => AppColors.onSurfaceVariant,
    };

    final bgColor = tone == StatusTone.neutral
        ? AppColors.surfaceContainerHigh
        : color.withValues(alpha: 0.10);
    final borderColor = tone == StatusTone.neutral
        ? AppColors.border
        : color.withValues(alpha: 0.22);

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: compact ? 24 : 28),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? AppSpacing.sm : 10,
          vertical: compact ? 2 : AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadii.control),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: compact ? 14 : 16, color: color),
              const SizedBox(width: AppSpacing.xs),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (compact ? AppTypography.labelSm : AppTypography.labelMd)
                    .copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
