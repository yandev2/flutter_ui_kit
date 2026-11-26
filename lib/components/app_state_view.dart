import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/theme.dart';
import 'app_button.dart';

/// Komponen tampilan kosong (*empty state*) saat data tidak tersedia atau pencarian nihil.
class AppEmptyState extends StatelessWidget {
  final String title;
  final String? description;
  final HeroIcons icon;
  final Widget? illustration;
  final Color? iconColor;
  final String? actionText;
  final VoidCallback? onAction;
  final String? secondaryActionText;
  final VoidCallback? onSecondaryAction;
  final bool compact;
  final bool isLoading;

  const AppEmptyState({
    super.key,
    required this.title,
    this.description,
    this.icon = HeroIcons.inbox,
    this.illustration,
    this.iconColor,
    this.actionText,
    this.onAction,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.compact = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return _BaseStateView(
      title: title,
      description: description,
      icon: icon,
      illustration: illustration,
      accentColor: iconColor ?? context.uiTheme.primary,
      primaryActionText: actionText,
      onPrimaryAction: onAction,
      secondaryActionText: secondaryActionText,
      onSecondaryAction: onSecondaryAction,
      compact: compact,
      isLoading: isLoading,
    );
  }
}

/// Komponen tampilan error (*error state*) saat terjadi kegagalan memuat data atau koneksi.
class AppErrorState extends StatelessWidget {
  final String title;
  final String? description;
  final HeroIcons icon;
  final Widget? illustration;
  final Color? iconColor;
  final String retryText;
  final VoidCallback? onRetry;
  final String? secondaryActionText;
  final VoidCallback? onSecondaryAction;
  final bool compact;
  final bool isLoading;

  const AppErrorState({
    super.key,
    this.title = 'Terjadi Kesalahan',
    this.description,
    this.icon = HeroIcons.exclamationTriangle,
    this.illustration,
    this.iconColor,
    this.retryText = 'Coba Lagi',
    this.onRetry,
    this.secondaryActionText,
    this.onSecondaryAction,
    this.compact = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return _BaseStateView(
      title: title,
      description: description,
      icon: icon,
      illustration: illustration,
      accentColor: iconColor ?? context.uiTheme.danger,
      primaryActionText: onRetry != null ? retryText : null,
      onPrimaryAction: onRetry,
      primaryActionIcon: Icons.refresh_rounded,
      secondaryActionText: secondaryActionText,
      onSecondaryAction: onSecondaryAction,
      compact: compact,
      isLoading: isLoading,
    );
  }
}

class _BaseStateView extends StatelessWidget {
  final String title;
  final String? description;
  final HeroIcons icon;
  final Widget? illustration;
  final Color accentColor;
  final String? primaryActionText;
  final VoidCallback? onPrimaryAction;
  final IconData? primaryActionIcon;
  final String? secondaryActionText;
  final VoidCallback? onSecondaryAction;
  final bool compact;
  final bool isLoading;

  const _BaseStateView({
    required this.title,
    this.description,
    required this.icon,
    this.illustration,
    required this.accentColor,
    this.primaryActionText,
    this.onPrimaryAction,
    this.primaryActionIcon,
    this.secondaryActionText,
    this.onSecondaryAction,
    required this.compact,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final vPad = compact ? AppSpacing.md : AppSpacing.xl;
    final circleSize = compact ? size(52) : size(72);
    final iconSz = compact ? size(26) : size(36);

    final body = Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: vPad),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            illustration ??
                Skeleton.leaf(
                  child: Container(
                    width: circleSize,
                    height: circleSize,
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: HeroIcon(icon, color: accentColor, size: iconSz),
                  ),
                ),
            SizedBox(height: compact ? sizeHeight(12) : sizeHeight(16)),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: compact ? size(15) : size(17),
                color: uiTheme.onBackground,
              ),
            ),
            if (description != null) ...[
              SizedBox(height: sizeHeight(6)),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: compact ? size(12) : size(13),
                  color: uiTheme.hintColor,
                  height: 1.45,
                ),
              ),
            ],
            if ((primaryActionText != null && onPrimaryAction != null) ||
                (secondaryActionText != null &&
                    onSecondaryAction != null)) ...[
              SizedBox(height: compact ? sizeHeight(14) : sizeHeight(20)),
              Wrap(
                spacing: size(10),
                runSpacing: sizeHeight(10),
                alignment: WrapAlignment.center,
                children: [
                  if (secondaryActionText != null &&
                      onSecondaryAction != null)
                    AppButton(
                      text: secondaryActionText,
                      variant: AppButtonVariant.outline,
                      size: compact
                          ? AppButtonSize.small
                          : AppButtonSize.medium,
                      onPressed: onSecondaryAction,
                    ),
                  if (primaryActionText != null && onPrimaryAction != null)
                    AppButton(
                      text: primaryActionText,
                      icon: primaryActionIcon,
                      color: accentColor,
                      size: compact
                          ? AppButtonSize.small
                          : AppButtonSize.medium,
                      onPressed: onPrimaryAction,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );

    if (isLoading) {
      return Skeletonizer(enabled: true, child: body);
    }
    return body;
  }
}

