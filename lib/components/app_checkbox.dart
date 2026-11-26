import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Varian visual untuk [AppCheckbox].
enum AppCheckboxVariant { solid, outline }

/// Komponen checkbox kustom yang konsisten dengan [UIComponentTheme].
///
/// Mendukung mode dua state (`true`/`false`) maupun [tristate] (`true`/`false`/`null`),
/// serta opsional [title] dan [description].
class AppCheckbox extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final bool tristate;
  final AppCheckboxVariant variant;
  final Color? activeColor;
  final Color? checkColor;
  final Color? backgroundColor;
  final double? boxSize;
  final double? borderRadius;

  final String? title;
  final String? description;
  final double? titleSize;
  final double? descriptionSize;
  final bool enabled;

  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.tristate = false,
    this.variant = AppCheckboxVariant.solid,
    this.activeColor,
    this.checkColor,
    this.backgroundColor,
    this.boxSize,
    this.borderRadius,
    this.title,
    this.description,
    this.titleSize,
    this.descriptionSize,
    this.enabled = true,
  }) : assert(
         tristate || value != null,
         'value cannot be null unless tristate is true',
       );

  bool get _isCheckedOrIndeterminate => value == true || value == null;

  void _handleTap() {
    if (!enabled || onChanged == null) return;
    if (!tristate) {
      onChanged!(!(value ?? false));
      return;
    }
    if (value == false) {
      onChanged!(true);
    } else if (value == true) {
      onChanged!(null);
    } else {
      onChanged!(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final primary = activeColor ?? uiTheme.primary;
    final resolvedSize = boxSize ?? size(20);
    final resolvedRadius = borderRadius ?? size(6);
    final isInteractive = enabled && onChanged != null;

    Color boxBg = backgroundColor ?? uiTheme.surface;
    Color borderColor = uiTheme.borderColor;
    Color iconColor = Colors.transparent;

    if (_isCheckedOrIndeterminate) {
      switch (variant) {
        case AppCheckboxVariant.solid:
          boxBg = primary;
          borderColor = primary;
          iconColor = checkColor ?? uiTheme.onPrimary;
        case AppCheckboxVariant.outline:
          boxBg = backgroundColor ?? primary.withValues(alpha: 0.08);
          borderColor = primary;
          iconColor = checkColor ?? primary;
      }
    }

    final checkboxBox = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: resolvedSize,
      height: resolvedSize,
      decoration: BoxDecoration(
        color: boxBg,
        borderRadius: BorderRadius.circular(resolvedRadius),
        border: Border.all(
          color: borderColor,
          width: _isCheckedOrIndeterminate ? size(1.5) : size(1),
        ),
      ),
      alignment: Alignment.center,
      child: _isCheckedOrIndeterminate
          ? Icon(
              value == null ? Icons.remove_rounded : Icons.check_rounded,
              size: resolvedSize * 0.72,
              color: iconColor,
            )
          : null,
    );

    Widget content = checkboxBox;
    if (title != null) {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: size(1)),
            child: checkboxBox,
          ),
          SizedBox(width: size(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: titleSize ?? size(14),
                    fontWeight: FontWeight.bold,
                    color: uiTheme.onBackground,
                  ),
                ),
                if (description != null) ...[
                  SizedBox(height: sizeHeight(4)),
                  Text(
                    description!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: descriptionSize ?? size(12),
                      color: uiTheme.hintColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    return Opacity(
      opacity: isInteractive ? 1.0 : 0.5,
      child: GestureDetector(
        onTap: isInteractive ? _handleTap : null,
        behavior: HitTestBehavior.opaque,
        child: content,
      ),
    );
  }
}

