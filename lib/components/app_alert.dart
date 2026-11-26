import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Varian semantik untuk [AppAlert].
enum AppAlertVariant { info, success, warning, error }

/// Gaya tampilan kotak untuk [AppAlert].
enum AppAlertStyle { smooth, outline, solid }

/// Banner / kotak pesan inline permanen di dalam halaman atau form.
class AppAlert extends StatelessWidget {
  final String title;
  final String? description;
  final AppAlertVariant variant;
  final AppAlertStyle style;
  final HeroIcons? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool dismissible;
  final VoidCallback? onDismissed;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  const AppAlert({
    super.key,
    required this.title,
    this.description,
    this.variant = AppAlertVariant.info,
    this.style = AppAlertStyle.smooth,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.dismissible = false,
    this.onDismissed,
    this.borderRadius,
    this.padding,
  });

  ({Color color, HeroIcons icon}) _resolveVariant(UIComponentTheme uiTheme) {
    switch (variant) {
      case AppAlertVariant.info:
        return (color: uiTheme.info, icon: HeroIcons.informationCircle);
      case AppAlertVariant.success:
        return (color: uiTheme.success, icon: HeroIcons.checkCircle);
      case AppAlertVariant.warning:
        return (color: uiTheme.warning, icon: HeroIcons.exclamationTriangle);
      case AppAlertVariant.error:
        return (color: uiTheme.danger, icon: HeroIcons.exclamationCircle);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final resolved = _resolveVariant(uiTheme);
    final accent = resolved.color;
    final resolvedIcon = icon ?? resolved.icon;
    final radius = borderRadius ?? size(12);

    Color bgColor;
    Color titleColor;
    Color descColor;
    Color iconColor;
    Border? border;

    switch (style) {
      case AppAlertStyle.smooth:
        bgColor = accent.withValues(alpha: 0.1);
        titleColor = uiTheme.onSurface;
        descColor = uiTheme.onSurface.withValues(alpha: 0.8);
        iconColor = accent;
        border = Border.all(color: accent.withValues(alpha: 0.3));
      case AppAlertStyle.outline:
        bgColor = uiTheme.surface;
        titleColor = uiTheme.onSurface;
        descColor = uiTheme.hintColor;
        iconColor = accent;
        border = Border.all(color: accent, width: 1.2);
      case AppAlertStyle.solid:
        bgColor = accent;
        titleColor = Colors.white;
        descColor = Colors.white.withValues(alpha: 0.9);
        iconColor = Colors.white;
    }

    return Container(
      padding: padding ?? EdgeInsets.all(size(14)),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: border,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: size(1)),
            child: HeroIcon(
              resolvedIcon,
              color: iconColor,
              size: size(20),
              style: HeroIconStyle.solid,
            ),
          ),
          SizedBox(width: size(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.bold,
                    fontSize: size(14),
                  ),
                ),
                if (description != null) ...[
                  SizedBox(height: sizeHeight(4)),
                  Text(
                    description!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: descColor,
                      fontSize: size(12),
                      height: 1.45,
                    ),
                  ),
                ],
                if (actionLabel != null && onAction != null) ...[
                  SizedBox(height: sizeHeight(8)),
                  GestureDetector(
                    onTap: onAction,
                    behavior: HitTestBehavior.opaque,
                    child: Text(
                      actionLabel!,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: style == AppAlertStyle.solid
                            ? Colors.white
                            : accent,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        decorationColor: style == AppAlertStyle.solid
                            ? Colors.white
                            : accent,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (dismissible) ...[
            SizedBox(width: size(8)),
            GestureDetector(
              onTap: onDismissed,
              behavior: HitTestBehavior.opaque,
              child: HeroIcon(
                HeroIcons.xMark,
                size: size(18),
                color: style == AppAlertStyle.solid
                    ? Colors.white
                    : uiTheme.hintColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

