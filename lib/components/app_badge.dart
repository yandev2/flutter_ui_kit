import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Nada warna semantik untuk [AppBadge] dan [AppChip].
enum AppBadgeTone { primary, success, warning, danger, info, neutral }

/// Varian gaya untuk [AppBadge].
enum AppBadgeVariant { smooth, solid, outline }

/// Ukuran untuk [AppBadge].
enum AppBadgeSize { small, medium, large }

Color _resolveBadgeColor(UIComponentTheme uiTheme, AppBadgeTone tone) {
  switch (tone) {
    case AppBadgeTone.primary:
      return uiTheme.primary;
    case AppBadgeTone.success:
      return uiTheme.success;
    case AppBadgeTone.warning:
      return uiTheme.warning;
    case AppBadgeTone.danger:
      return uiTheme.danger;
    case AppBadgeTone.info:
      return uiTheme.info;
    case AppBadgeTone.neutral:
      return uiTheme.hintColor;
  }
}

/// Tag / label status bertema dengan varian `smooth`, `solid`, dan `outline`.
class AppBadge extends StatelessWidget {
  final String label;
  final AppBadgeTone tone;
  final AppBadgeVariant variant;
  final AppBadgeSize size;
  final HeroIcons? icon;
  final bool showDot;
  final Color? color;
  final Color? textColor;
  final double? borderRadius;
  final VoidCallback? onTap;
  final VoidCallback? onDeleted;

  const AppBadge({
    super.key,
    required this.label,
    this.tone = AppBadgeTone.primary,
    this.variant = AppBadgeVariant.smooth,
    this.size = AppBadgeSize.medium,
    this.icon,
    this.showDot = false,
    this.color,
    this.textColor,
    this.borderRadius,
    this.onTap,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final baseColor = color ?? _resolveBadgeColor(uiTheme, tone);

    Color bgColor;
    Color fgColor;
    BorderSide borderSide = BorderSide.none;

    switch (variant) {
      case AppBadgeVariant.smooth:
        bgColor = baseColor.withValues(alpha: 0.12);
        fgColor = textColor ?? baseColor;
      case AppBadgeVariant.solid:
        bgColor = baseColor;
        fgColor = textColor ?? Colors.white;
      case AppBadgeVariant.outline:
        bgColor = Colors.transparent;
        fgColor = textColor ?? baseColor;
        borderSide = BorderSide(color: baseColor.withValues(alpha: 0.6));
    }

    double hPad;
    double vPad;
    double fontSize;
    double iconSz;

    switch (size) {
      case AppBadgeSize.small:
        hPad = 8;
        vPad = 3;
        fontSize = 10;
        iconSz = 12;
      case AppBadgeSize.medium:
        hPad = 10;
        vPad = 5;
        fontSize = 12;
        iconSz = 14;
      case AppBadgeSize.large:
        hPad = 12;
        vPad = 7;
        fontSize = 13;
        iconSz = 16;
    }

    final radius = borderRadius ?? AppRadius.circular;

    return Material(
      color: bgColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: borderSide,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: hPad * scale(),
            vertical: vPad * scale(),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showDot) ...[
                Container(
                  width: 6 * scale(),
                  height: 6 * scale(),
                  decoration: BoxDecoration(
                    color: fgColor,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6 * scale()),
              ] else if (icon != null) ...[
                HeroIcon(icon!, size: iconSz * scale(), color: fgColor),
                SizedBox(width: 5 * scale()),
              ],
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: fgColor,
                  fontSize: fontSize * scale(),
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (onDeleted != null) ...[
                SizedBox(width: 4 * scale()),
                GestureDetector(
                  onTap: onDeleted,
                  behavior: HitTestBehavior.opaque,
                  child: Icon(
                    Icons.close_rounded,
                    size: iconSz * scale(),
                    color: fgColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Badge penghitung notifikasi (misal angka `3` atau `99+`) di pojok widget [child].
class AppCountBadge extends StatelessWidget {
  final Widget child;
  final int count;
  final int maxCount;
  final bool showZero;
  final bool dotOnly;
  final Color? color;
  final Color? textColor;
  final AlignmentGeometry alignment;
  final Offset offset;

  const AppCountBadge({
    super.key,
    required this.child,
    required this.count,
    this.maxCount = 99,
    this.showZero = false,
    this.dotOnly = false,
    this.color,
    this.textColor,
    this.alignment = Alignment.topRight,
    this.offset = const Offset(4, -4),
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final shouldShow = dotOnly ? count > 0 || showZero : (count > 0 || showZero);
    if (!shouldShow) return child;

    final badgeBg = color ?? uiTheme.danger;
    final badgeFg = textColor ?? Colors.white;
    final label = count > maxCount ? '$maxCount+' : '$count';

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned.fill(
          child: Align(
            alignment: alignment,
            child: Transform.translate(
              offset: offset,
              child: dotOnly
                  ? Container(
                      width: size(10),
                      height: size(10),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: uiTheme.surface,
                          width: size(1.5),
                        ),
                      ),
                    )
                  : Container(
                      constraints: BoxConstraints(
                        minWidth: size(18),
                        minHeight: size(18),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: size(5),
                        vertical: size(1),
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(AppRadius.circular),
                        border: Border.all(
                          color: uiTheme.surface,
                          width: size(1.5),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        label,
                        style: TextStyle(
                          color: badgeFg,
                          fontSize: size(10),
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Chip interaktif untuk filter, kategori, atau tag yang dapat dipilih / dihapus.
class AppChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final VoidCallback? onDeleted;
  final HeroIcons? icon;
  final Color? activeColor;
  final Color? backgroundColor;
  final double? borderRadius;

  const AppChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.onDeleted,
    this.icon,
    this.activeColor,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final primary = activeColor ?? uiTheme.primary;
    final radius = borderRadius ?? AppRadius.circular;

    final bgColor = selected
        ? primary.withValues(alpha: 0.14)
        : (backgroundColor ?? uiTheme.surface);
    final borderColor = selected ? primary : uiTheme.borderColor;
    final fgColor = selected ? primary : uiTheme.onSurface;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: size(1)),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onSelected != null ? () => onSelected!(!selected) : null,
          borderRadius: BorderRadius.circular(radius),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size(12),
              vertical: sizeHeight(7),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  HeroIcon(icon!, size: size(15), color: fgColor),
                  SizedBox(width: size(6)),
                ] else if (selected && onSelected != null) ...[
                  Icon(Icons.check_rounded, size: size(15), color: fgColor),
                  SizedBox(width: size(5)),
                ],
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: fgColor,
                    fontSize: size(12),
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
                if (onDeleted != null) ...[
                  SizedBox(width: size(6)),
                  GestureDetector(
                    onTap: onDeleted,
                    behavior: HitTestBehavior.opaque,
                    child: Icon(
                      Icons.close_rounded,
                      size: size(15),
                      color: fgColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

