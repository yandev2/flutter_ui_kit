import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../theme/theme.dart';

/// Segmen zona warna pada [AppGaugeChart].
class AppGaugeSegment {
  final double ratio;
  final Color color;

  const AppGaugeSegment({required this.ratio, required this.color});
}

/// Gauge Chart setengah lingkaran (180°) berbasis CustomPainter untuk
/// menampilkan skor KPI, utilisasi kuota, atau pencapaian target.
class AppGaugeChart extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final String? label;
  final String? formattedValue;
  final String? subtitle;
  final Color? color;
  final List<Color>? gradientColors;
  final List<AppGaugeSegment>? segments;
  final double? diameter;
  final double? strokeWidth;
  final bool showThumb;
  final bool animateOnAppear;
  final Duration animationDuration;
  final bool isLoading;

  const AppGaugeChart({
    super.key,
    required this.value,
    this.min = 0,
    this.max = 100,
    this.label,
    this.formattedValue,
    this.subtitle,
    this.color,
    this.gradientColors,
    this.segments,
    this.diameter,
    this.strokeWidth,
    this.showThumb = true,
    this.animateOnAppear = true,
    this.animationDuration = const Duration(milliseconds: 1000),
    this.isLoading = false,
  });

  @override
  State<AppGaugeChart> createState() => _AppGaugeChartState();
}

class _AppGaugeChartState extends State<AppGaugeChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  double get _normalizedTarget {
    final span = widget.max - widget.min;
    if (span <= 0) return 0;
    return ((widget.value - widget.min) / span).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
    _animation = Tween<double>(
      begin: widget.animateOnAppear ? 0.0 : _normalizedTarget,
      end: _normalizedTarget,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    if (widget.animateOnAppear) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(covariant AppGaugeChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.min != widget.min ||
        oldWidget.max != widget.max) {
      _animation = Tween<double>(
        begin: _animation.value,
        end: _normalizedTarget,
      ).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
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
    final theme = Theme.of(context);
    final resolvedDiameter = widget.diameter ?? size(200);
    final resolvedStroke = widget.strokeWidth ?? size(16);
    final gaugeHeight = resolvedDiameter * 0.62;
    final activeColor = widget.color ?? uiTheme.primary;
    final displayValue =
        widget.formattedValue ?? widget.value.round().toString();

    if (widget.isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Center(
          child: Skeleton.leaf(
            child: Container(
              width: resolvedDiameter,
              height: gaugeHeight,
              decoration: BoxDecoration(
                color: uiTheme.borderColor.withValues(alpha: 0.3),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(resolvedDiameter),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Center(
      child: SizedBox(
        width: resolvedDiameter,
        height: gaugeHeight,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            return Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CustomPaint(
                  size: Size(resolvedDiameter, gaugeHeight),
                  painter: _GaugeChartPainter(
                    progress: _animation.value,
                    strokeWidth: resolvedStroke,
                    trackColor: uiTheme.borderColor.withValues(alpha: 0.35),
                    color: activeColor,
                    gradientColors: widget.gradientColors,
                    segments: widget.segments,
                    showThumb: widget.showThumb,
                    thumbBorderColor: uiTheme.surface,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: sizeHeight(6)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.label != null)
                        Text(
                          widget.label!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: uiTheme.hintColor,
                            fontSize: size(11),
                          ),
                        ),
                      Text(
                        displayValue,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: uiTheme.onBackground,
                          fontWeight: FontWeight.bold,
                          fontSize: size(28),
                        ),
                      ),
                      if (widget.subtitle != null)
                        Text(
                          widget.subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: uiTheme.hintColor,
                            fontSize: size(11),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _GaugeChartPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color trackColor;
  final Color color;
  final List<Color>? gradientColors;
  final List<AppGaugeSegment>? segments;
  final bool showThumb;
  final Color thumbBorderColor;

  const _GaugeChartPainter({
    required this.progress,
    required this.strokeWidth,
    required this.trackColor,
    required this.color,
    this.gradientColors,
    this.segments,
    required this.showThumb,
    required this.thumbBorderColor,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final radius = (canvasSize.width - strokeWidth) / 2;
    final center = Offset(canvasSize.width / 2, radius + strokeWidth / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    if (segments != null && segments!.isNotEmpty) {
      final totalRatio = segments!.fold<double>(0, (s, e) => s + e.ratio);
      var start = math.pi;
      for (final seg in segments!) {
        final sweep = totalRatio > 0 ? (seg.ratio / totalRatio) * math.pi : 0.0;
        canvas.drawArc(
          rect,
          start,
          sweep,
          false,
          Paint()
            ..color = seg.color.withValues(alpha: 0.25)
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth
            ..strokeCap = StrokeCap.butt,
        );
        start += sweep;
      }
    } else {
      canvas.drawArc(
        rect,
        math.pi,
        math.pi,
        false,
        Paint()
          ..color = trackColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round,
      );
    }

    if (progress > 0) {
      final sweep = math.pi * progress.clamp(0.0, 1.0);
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      if (gradientColors != null && gradientColors!.length >= 2) {
        paint.shader = SweepGradient(
          colors: gradientColors!,
          startAngle: math.pi,
          endAngle: 2 * math.pi,
        ).createShader(rect);
      } else {
        paint.color = color;
      }

      canvas.drawArc(rect, math.pi, sweep, false, paint);

      if (showThumb) {
        final angle = math.pi + sweep;
        final thumbPos = Offset(
          center.dx + radius * math.cos(angle),
          center.dy + radius * math.sin(angle),
        );
        final thumbColor = gradientColors != null && gradientColors!.isNotEmpty
            ? gradientColors!.last
            : color;
        canvas.drawCircle(
          thumbPos,
          strokeWidth * 0.62,
          Paint()..color = thumbBorderColor,
        );
        canvas.drawCircle(
          thumbPos,
          strokeWidth * 0.42,
          Paint()..color = thumbColor,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _GaugeChartPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.gradientColors != gradientColors ||
        oldDelegate.segments != segments;
  }
}

