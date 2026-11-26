import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../theme/theme.dart';

/// Gaya visual untuk [AppSparkline].
enum AppSparklineStyle { line, bar }

/// Mini chart ringkas tanpa sumbu/grid untuk disematkan pada kartu metrik
/// (`AppCard.stat`) atau sel tabel (`AppDataTable`).
class AppSparkline extends StatefulWidget {
  final List<double> values;
  final AppSparklineStyle style;
  final Color? color;
  final bool autoTrendColor;
  final double strokeWidth;
  final bool curved;
  final bool showArea;
  final bool showLastDot;
  final double? width;
  final double? height;
  final bool animateOnAppear;
  final Duration animationDuration;
  final bool isLoading;

  const AppSparkline({
    super.key,
    required this.values,
    this.style = AppSparklineStyle.line,
    this.color,
    this.autoTrendColor = true,
    this.strokeWidth = 2.0,
    this.curved = true,
    this.showArea = true,
    this.showLastDot = true,
    this.width,
    this.height,
    this.animateOnAppear = true,
    this.animationDuration = const Duration(milliseconds: 700),
    this.isLoading = false,
  });

  @override
  State<AppSparkline> createState() => _AppSparklineState();
}

class _AppSparklineState extends State<AppSparkline>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    if (widget.animateOnAppear) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(covariant AppSparkline oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.values != widget.values && widget.animateOnAppear) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final resolvedHeight = widget.height ?? sizeHeight(42);
    final resolvedWidth = widget.width;

    if (widget.isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Skeleton.leaf(
          child: Container(
            width: resolvedWidth ?? double.infinity,
            height: resolvedHeight,
            decoration: BoxDecoration(
              color: uiTheme.borderColor.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(size(6)),
            ),
          ),
        ),
      );
    }

    Color resolvedColor;
    if (widget.color != null) {
      resolvedColor = widget.color!;
    } else if (widget.autoTrendColor && widget.values.length >= 2) {
      resolvedColor = widget.values.last >= widget.values.first
          ? uiTheme.success
          : uiTheme.danger;
    } else {
      resolvedColor = uiTheme.primary;
    }

    return SizedBox(
      width: resolvedWidth ?? double.infinity,
      height: resolvedHeight,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          return CustomPaint(
            painter: _SparklinePainter(
              values: widget.values,
              style: widget.style,
              color: resolvedColor,
              strokeWidth: widget.strokeWidth,
              curved: widget.curved,
              showArea: widget.showArea,
              showLastDot: widget.showLastDot,
              progress: _animation.value,
            ),
          );
        },
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final List<double> values;
  final AppSparklineStyle style;
  final Color color;
  final double strokeWidth;
  final bool curved;
  final bool showArea;
  final bool showLastDot;
  final double progress;

  const _SparklinePainter({
    required this.values,
    required this.style,
    required this.color,
    required this.strokeWidth,
    required this.curved,
    required this.showArea,
    required this.showLastDot,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    if (values.isEmpty) return;

    final minV = values.reduce(math.min);
    final maxV = values.reduce(math.max);
    final span = (maxV - minV).abs() < 1e-6 ? 1.0 : (maxV - minV);
    final padY = size(4);
    final usableH = math.max(1.0, canvasSize.height - padY * 2);

    if (style == AppSparklineStyle.bar) {
      final slotW = canvasSize.width / values.length;
      final barW = math.max(2.0, slotW * 0.65);
      for (var i = 0; i < values.length; i++) {
        final norm = (maxV - minV).abs() < 1e-6
            ? 0.5
            : (values[i] - minV) / span;
        final barH = math.max(3.0, (norm * usableH + padY) * progress);
        final x = i * slotW + (slotW - barW) / 2;
        final rect = Rect.fromLTWH(x, canvasSize.height - barH, barW, barH);
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(size(2))),
          Paint()
            ..color = i == values.length - 1
                ? color
                : color.withValues(alpha: 0.55),
        );
      }
      return;
    }

    final pts = <Offset>[];
    for (var i = 0; i < values.length; i++) {
      final x = values.length == 1
          ? canvasSize.width / 2
          : (i / (values.length - 1)) * canvasSize.width;
      final norm = (maxV - minV).abs() < 1e-6 ? 0.5 : (values[i] - minV) / span;
      final y = canvasSize.height - padY - norm * usableH;
      pts.add(Offset(x, y));
    }

    canvas.save();
    canvas.clipRect(
      Rect.fromLTWH(
        -size(6),
        0,
        (canvasSize.width + size(12)) * progress.clamp(0.0, 1.0),
        canvasSize.height,
      ),
    );

    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    if (curved && pts.length > 1) {
      for (var i = 0; i < pts.length - 1; i++) {
        final p0 = pts[i];
        final p1 = pts[i + 1];
        final ctrlX = (p0.dx + p1.dx) / 2;
        path.cubicTo(ctrlX, p0.dy, ctrlX, p1.dy, p1.dx, p1.dy);
      }
    } else {
      for (var i = 1; i < pts.length; i++) {
        path.lineTo(pts[i].dx, pts[i].dy);
      }
    }

    if (showArea && pts.length > 1) {
      final areaPath = Path.from(path)
        ..lineTo(pts.last.dx, canvasSize.height)
        ..lineTo(pts.first.dx, canvasSize.height)
        ..close();
      canvas.drawPath(
        areaPath,
        Paint()
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(0, canvasSize.height),
            [color.withValues(alpha: 0.25), color.withValues(alpha: 0.0)],
          ),
      );
    }

    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    if (showLastDot && progress > 0.9) {
      canvas.drawCircle(pts.last, size(3.5), Paint()..color = color);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.values != values ||
        oldDelegate.color != color ||
        oldDelegate.style != style;
  }
}

