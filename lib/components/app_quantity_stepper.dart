import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/theme.dart';
import 'app_button.dart';

/// Input counter jumlah (`- [value] +`) dengan batas [min], [max], dan [step].
class AppQuantityStepper extends StatelessWidget {
  final int value;
  final int min;
  final int? max;
  final int step;
  final ValueChanged<int>? onChanged;
  final String? title;
  final String? description;
  final AppButtonSize size;
  final Color? color;
  final bool enabled;
  final bool isLoading;

  const AppQuantityStepper({
    super.key,
    required this.value,
    this.min = 0,
    this.max,
    this.step = 1,
    required this.onChanged,
    this.title,
    this.description,
    this.size = AppButtonSize.medium,
    this.color,
    this.enabled = true,
    this.isLoading = false,
  }) : assert(step > 0, 'step must be greater than 0');

  bool get _canDecrement => enabled && !isLoading && (value - step >= min);
  bool get _canIncrement =>
      enabled && !isLoading && (max == null || value + step <= max!);

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final accent = color ?? uiTheme.primary;

    double buttonDim;
    double fontSize;
    double minValueWidth;

    switch (size) {
      case AppButtonSize.small:
        buttonDim = 28 * scale();
        fontSize = 13 * scale();
        minValueWidth = 30 * scale();
      case AppButtonSize.medium:
        buttonDim = 34 * scale();
        fontSize = 15 * scale();
        minValueWidth = 36 * scale();
      case AppButtonSize.large:
        buttonDim = 42 * scale();
        fontSize = 17 * scale();
        minValueWidth = 44 * scale();
    }

    final stepperControl = Container(
      padding: EdgeInsets.all(3 * scale()),
      decoration: BoxDecoration(
        color: uiTheme.surface,
        borderRadius: BorderRadius.circular(10 * scale()),
        border: Border.all(color: uiTheme.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.remove_rounded,
            dimension: buttonDim,
            enabled: _canDecrement,
            accent: accent,
            onTap: _canDecrement ? () => onChanged?.call(value - step) : null,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: minValueWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8 * scale()),
              child: Text(
                '$value',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: enabled ? uiTheme.onSurface : uiTheme.disabledColor,
                ),
              ),
            ),
          ),
          _StepperButton(
            icon: Icons.add_rounded,
            dimension: buttonDim,
            enabled: _canIncrement,
            accent: accent,
            filled: true,
            onTap: _canIncrement ? () => onChanged?.call(value + step) : null,
          ),
        ],
      ),
    );

    Widget result = stepperControl;
    if (title != null || description != null) {
      result = Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: uiTheme.onBackground,
                    ),
                  ),
                if (description != null) ...[
                  SizedBox(height: sizeHeight(2)),
                  Text(
                    description!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: uiTheme.hintColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: AppSpacing.md),
          stepperControl,
        ],
      );
    }

    if (isLoading) {
      return Skeletonizer(enabled: true, child: result);
    }
    return result;
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final double dimension;
  final bool enabled;
  final Color accent;
  final bool filled;
  final VoidCallback? onTap;

  const _StepperButton({
    required this.icon,
    required this.dimension,
    required this.enabled,
    required this.accent,
    this.filled = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final bg = !enabled
        ? uiTheme.borderColor.withValues(alpha: 0.35)
        : (filled ? accent : uiTheme.background);
    final fg = !enabled
        ? uiTheme.disabledColor
        : (filled ? Colors.white : uiTheme.onSurface);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(7 * scale()),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7 * scale()),
        child: SizedBox(
          width: dimension,
          height: dimension,
          child: Icon(icon, size: dimension * 0.55, color: fg),
        ),
      ),
    );
  }
}

