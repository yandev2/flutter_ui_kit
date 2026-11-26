import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Gaya garis untuk [AppDivider].
enum AppDividerVariant { solid, dashed }

/// Posisi teks label pada [AppDivider].
enum AppDividerLabelPosition { start, center, end }

/// Garis pemisah bertema dengan dukungan varian solid/dashed dan [label] opsional.
class AppDivider extends StatelessWidget {
  final String? label;
  final AppDividerVariant variant;
  final AppDividerLabelPosition labelPosition;
  final Color? color;
  final double? thickness;
  final double? dashWidth;
  final double? dashSpace;
  final TextStyle? labelStyle;
  final double? spacing;
  final EdgeInsetsGeometry? padding;

  const AppDivider({
    super.key,
    this.label,
    this.variant = AppDividerVariant.solid,
    this.labelPosition = AppDividerLabelPosition.center,
    this.color,
    this.thickness,
    this.dashWidth,
    this.dashSpace,
    this.labelStyle,
    this.spacing,
    this.padding,
  });

  Widget _buildLine(Color lineColor, double lineThickness) {
    if (variant == AppDividerVariant.solid) {
      return Container(
        height: lineThickness,
        color: lineColor,
      );
    }

    return SizedBox(
      height: lineThickness,
      child: CustomPaint(
        painter: _DashedLinePainter(
          color: lineColor,
          thickness: lineThickness,
          dashWidth: dashWidth ?? size(6),
          dashSpace: dashSpace ?? size(4),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final lineColor = color ?? uiTheme.borderColor;
    final lineThickness = thickness ?? 1.0;
    final gap = spacing ?? size(12);

    Widget result;
    if (label == null || label!.isEmpty) {
      result = _buildLine(lineColor, lineThickness);
    } else {
      final textWidget = Text(
        label!,
        style: labelStyle ??
            Theme.of(context).textTheme.bodySmall?.copyWith(
              color: uiTheme.hintColor,
              fontWeight: FontWeight.w500,
              fontSize: size(12),
            ),
      );

      switch (labelPosition) {
        case AppDividerLabelPosition.start:
          result = Row(
            children: [
              textWidget,
              SizedBox(width: gap),
              Expanded(child: _buildLine(lineColor, lineThickness)),
            ],
          );
        case AppDividerLabelPosition.center:
          result = Row(
            children: [
              Expanded(child: _buildLine(lineColor, lineThickness)),
              SizedBox(width: gap),
              textWidget,
              SizedBox(width: gap),
              Expanded(child: _buildLine(lineColor, lineThickness)),
            ],
          );
        case AppDividerLabelPosition.end:
          result = Row(
            children: [
              Expanded(child: _buildLine(lineColor, lineThickness)),
              SizedBox(width: gap),
              textWidget,
            ],
          );
      }
    }

    if (padding != null) {
      return Padding(padding: padding!, child: result);
    }
    return result;
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double thickness;
  final double dashWidth;
  final double dashSpace;

  const _DashedLinePainter({
    required this.color,
    required this.thickness,
    required this.dashWidth,
    required this.dashSpace,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;

    double startX = 0;
    final y = size.height / 2;
    while (startX < size.width) {
      final endX = (startX + dashWidth).clamp(0.0, size.width);
      canvas.drawLine(Offset(startX, y), Offset(endX, y), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.thickness != thickness ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashSpace != dashSpace;
  }
}

