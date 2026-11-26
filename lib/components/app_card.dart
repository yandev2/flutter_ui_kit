import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/theme.dart';

/// Varian tampilan untuk [AppCard].
enum AppCardVariant { outlined, elevated, filled }

/// Kartu kontainer bertema [UIComponentTheme] dengan varian `outlined`, `elevated`,
/// dan `filled`, dukungan [onTap] ripple, serta mode [isLoading] (Skeletonizer).
class AppCard extends StatelessWidget {
  final Widget child;
  final AppCardVariant variant;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onTap;
  final bool isLoading;

  const AppCard({
    super.key,
    required this.child,
    this.variant = AppCardVariant.outlined,
    this.padding,
    this.margin,
    this.borderRadius,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth,
    this.onTap,
    this.isLoading = false,
  });

  /// Preset kartu statistik / KPI untuk dashboard.
  static Widget stat({
    Key? key,
    required String title,
    required String value,
    String? subtitle,
    HeroIcons? icon,
    Color? accentColor,
    String? trend,
    bool? isTrendPositive,
    AppCardVariant variant = AppCardVariant.outlined,
    VoidCallback? onTap,
    bool isLoading = false,
  }) {
    return _AppStatCard(
      key: key,
      title: title,
      value: value,
      subtitle: subtitle,
      icon: icon,
      accentColor: accentColor,
      trend: trend,
      isTrendPositive: isTrendPositive,
      variant: variant,
      onTap: onTap,
      isLoading: isLoading,
    );
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final radius = borderRadius ?? size(12);
    final resolvedPadding = padding ?? EdgeInsets.all(AppSpacing.md);

    Color bgColor;
    Border? border;
    List<BoxShadow>? shadows;

    switch (variant) {
      case AppCardVariant.outlined:
        bgColor = backgroundColor ?? uiTheme.surface;
        border = Border.all(
          color: borderColor ?? uiTheme.borderColor,
          width: borderWidth ?? 1,
        );
      case AppCardVariant.elevated:
        bgColor = backgroundColor ?? uiTheme.cardColor;
        if (borderColor != null) {
          border = Border.all(color: borderColor!, width: borderWidth ?? 1);
        }
        shadows = [
          BoxShadow(
            color: uiTheme.shadowColor.withValues(alpha: 0.08),
            blurRadius: size(14),
            offset: const Offset(0, 4),
          ),
        ];
      case AppCardVariant.filled:
        bgColor = backgroundColor ?? uiTheme.background;
        if (borderColor != null) {
          border = Border.all(color: borderColor!, width: borderWidth ?? 1);
        }
    }

    Widget cardBody = Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: border,
        boxShadow: shadows,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(radius),
          child: Padding(padding: resolvedPadding, child: child),
        ),
      ),
    );

    if (margin != null) {
      cardBody = Padding(padding: margin!, child: cardBody);
    }

    if (isLoading) {
      return Skeletonizer(enabled: true, child: cardBody);
    }
    return cardBody;
  }
}

class _AppStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final HeroIcons? icon;
  final Color? accentColor;
  final String? trend;
  final bool? isTrendPositive;
  final AppCardVariant variant;
  final VoidCallback? onTap;
  final bool isLoading;

  const _AppStatCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.accentColor,
    this.trend,
    this.isTrendPositive,
    required this.variant,
    this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final accent = accentColor ?? uiTheme.primary;
    final trendColor = isTrendPositive == null
        ? uiTheme.hintColor
        : (isTrendPositive! ? uiTheme.success : uiTheme.danger);

    return AppCard(
      variant: variant,
      onTap: onTap,
      isLoading: isLoading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: uiTheme.hintColor,
                    fontWeight: FontWeight.w500,
                    fontSize: size(12),
                  ),
                ),
              ),
              if (icon != null)
                Skeleton.leaf(
                  child: Container(
                    padding: EdgeInsets.all(size(8)),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(size(8)),
                    ),
                    child: HeroIcon(icon!, color: accent, size: size(18)),
                  ),
                ),
            ],
          ),
          SizedBox(height: sizeHeight(10)),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: uiTheme.onBackground,
              fontWeight: FontWeight.bold,
              fontSize: size(22),
            ),
          ),
          if (subtitle != null || trend != null) ...[
            SizedBox(height: sizeHeight(6)),
            Row(
              children: [
                if (trend != null) ...[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: size(6),
                      vertical: size(2),
                    ),
                    decoration: BoxDecoration(
                      color: trendColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(size(999)),
                    ),
                    child: Text(
                      trend!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: trendColor,
                        fontWeight: FontWeight.w600,
                        fontSize: size(11),
                      ),
                    ),
                  ),
                  if (subtitle != null) SizedBox(width: size(6)),
                ],
                if (subtitle != null)
                  Expanded(
                    child: Text(
                      subtitle!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: uiTheme.hintColor,
                        fontSize: size(11),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

