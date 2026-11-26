import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../theme/theme.dart';
import '../app_state_view.dart';
import 'app_chart_common.dart';

/// Satu seri garis pada [AppLineChart].
class AppLineSeries {
  final String name;
  final List<AppChartPoint> points;
  final Color? color;
  final double strokeWidth;
  final bool curved;
  final bool showArea;
  final bool showDots;
  final bool dashed;

  const AppLineSeries({
    required this.name,
    required this.points,
    this.color,
    this.strokeWidth = 2.5,
    this.curved = true,
    this.showArea = true,
    this.showDots = true,
    this.dashed = false,
  });
}

/// Line & Area Chart multi-series berbasis CustomPainter dengan animasi entrance,
/// area gradient, kurva Bezier opsional, legend interaktif, dan tooltip hover/tap.
class AppLineChart extends StatefulWidget {
  final List<AppLineSeries> series;
  final double? height;
  final bool showGrid;
  final bool showLegend;
  final bool showTooltip;
  final bool animateOnAppear;
  final Duration animationDuration;
  final String Function(double value)? valueFormatter;
  final bool isLoading;
  final Widget? emptyWidget;

  const AppLineChart({
    super.key,
    required this.series,
    this.height,
    this.showGrid = true,
    this.showLegend = true,
    this.showTooltip = true,
    this.animateOnAppear = true,
    this.animationDuration = const Duration(milliseconds: 900),
    this.valueFormatter,
    this.isLoading = false,
    this.emptyWidget,
  });

  @override
  State<AppLineChart> createState() => _AppLineChartState();
}

class _AppLineChartState extends State<AppLineChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Set<int> _hiddenSeries = {};
  int? _activePointIndex;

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
  void didUpdateWidget(covariant AppLineChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.series != widget.series && widget.animateOnAppear) {
      _activePointIndex = null;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _hasData =>
      widget.series.isNotEmpty && widget.series.any((s) => s.points.isNotEmpty);

  void _updateHoverIndex(Offset localPos, double chartWidth, int pointCount) {
    if (!widget.showTooltip || pointCount <= 0) return;
    final leftPad = size(44);
    final rightPad = size(12);
    final plotWidth = math.max(1.0, chartWidth - leftPad - rightPad);
    final relX = (localPos.dx - leftPad).clamp(0.0, plotWidth);

    final idx = pointCount == 1
        ? 0
        : ((relX / plotWidth) * (pointCount - 1)).round().clamp(0, pointCount - 1);

    if (_activePointIndex != idx) {
      setState(() => _activePointIndex = idx);
    }
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final chartHeight = widget.height ?? sizeHeight(220);

    if (widget.isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Skeleton.leaf(
          child: Container(
            height: chartHeight,
            decoration: BoxDecoration(
              color: uiTheme.borderColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(size(12)),
            ),
          ),
        ),
      );
    }

    if (!_hasData) {
      return widget.emptyWidget ??
          const AppEmptyState(
            title: 'Data grafik kosong',
            description: 'Belum ada data seri untuk ditampilkan.',
            compact: true,
          );
    }

    final palette = defaultChartPalette(uiTheme);
    final visibleEntries = <({int index, AppLineSeries series, Color color})>[];
    for (var i = 0; i < widget.series.length; i++) {
      if (!_hiddenSeries.contains(i) && widget.series[i].points.isNotEmpty) {
        visibleEntries.add((
          index: i,
          series: widget.series[i],
          color: widget.series[i].color ?? palette[i % palette.length],
        ));
      }
    }

    var minVal = double.infinity;
    var maxVal = double.negativeInfinity;
    var maxPoints = 0;
    List<String> xLabels = [];

    for (final entry in visibleEntries) {
      if (entry.series.points.length > maxPoints) {
        maxPoints = entry.series.points.length;
        xLabels = entry.series.points.map((p) => p.label).toList();
      }
      for (final p in entry.series.points) {
        if (p.value < minVal) minVal = p.value;
        if (p.value > maxVal) maxVal = p.value;
      }
    }

    if (visibleEntries.isEmpty) {
      minVal = 0;
      maxVal = 10;
      xLabels = widget.series.first.points.map((p) => p.label).toList();
      maxPoints = xLabels.length;
    }

    final bounds = computeChartAxisBounds(minVal, maxVal);
    final formatter = widget.valueFormatter ?? defaultChartValueFormatter;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: chartHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return MouseRegion(
                onHover: (event) =>
                    _updateHoverIndex(event.localPosition, width, maxPoints),
                onExit: (_) => setState(() => _activePointIndex = null),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapDown: (d) =>
                      _updateHoverIndex(d.localPosition, width, maxPoints),
                  onHorizontalDragUpdate: (d) =>
                      _updateHoverIndex(d.localPosition, width, maxPoints),
                  onTapUp: (_) {},
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedBuilder(
                        animation: _animation,
                        builder: (context, _) {
                          return CustomPaint(
                            size: Size(width, chartHeight),
                            painter: _LineChartPainter(
                              seriesList: visibleEntries
                                  .map((e) => (series: e.series, color: e.color))
                                  .toList(),
                              bounds: bounds,
                              xLabels: xLabels,
                              progress: _animation.value,
                              activeIndex: _activePointIndex,
                              showGrid: widget.showGrid,
                              formatter: formatter,
                              gridColor: uiTheme.borderColor,
                              labelColor: uiTheme.hintColor,
                              surfaceColor: uiTheme.surface,
                              indicatorColor: uiTheme.primary,
                              textStyle: Theme.of(context).textTheme.labelSmall,
                            ),
                          );
                        },
                      ),
                      if (widget.showTooltip &&
                          _activePointIndex != null &&
                          _activePointIndex! < maxPoints &&
                          visibleEntries.isNotEmpty)
                        _buildTooltipPositioned(
                          width,
                          maxPoints,
                          xLabels[_activePointIndex!],
                          visibleEntries,
                          formatter,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (widget.showLegend && widget.series.length > 1) ...[
          SizedBox(height: sizeHeight(12)),
          AppChartLegend(
            items: List.generate(widget.series.length, (i) {
              final s = widget.series[i];
              return AppChartLegendItem(
                label: s.name,
                color: s.color ?? palette[i % palette.length],
                isActive: !_hiddenSeries.contains(i),
              );
            }),
            onItemTap: (idx) {
              setState(() {
                if (_hiddenSeries.contains(idx)) {
                  _hiddenSeries.remove(idx);
                } else {
                  _hiddenSeries.add(idx);
                }
                _activePointIndex = null;
              });
            },
          ),
        ],
      ],
    );
  }

  Widget _buildTooltipPositioned(
    double chartWidth,
    int maxPoints,
    String title,
    List<({int index, AppLineSeries series, Color color})> visibleEntries,
    String Function(double) formatter,
  ) {
    final idx = _activePointIndex!;
    final leftPad = size(44);
    final rightPad = size(12);
    final plotWidth = math.max(1.0, chartWidth - leftPad - rightPad);
    final x = maxPoints == 1
        ? leftPad + plotWidth / 2
        : leftPad + (idx / (maxPoints - 1)) * plotWidth;

    final entries = <AppChartTooltipEntry>[];
    for (final item in visibleEntries) {
      if (idx < item.series.points.length) {
        final pt = item.series.points[idx];
        entries.add(
          AppChartTooltipEntry(
            label: item.series.name,
            value: pt.tooltipLabel ?? formatter(pt.value),
            color: item.color,
          ),
        );
      }
    }

    final placeLeft = x > chartWidth * 0.55;
    return Positioned(
      top: sizeHeight(6),
      left: placeLeft ? null : math.min(x + 10, chartWidth - size(160)),
      right: placeLeft ? math.max(8, chartWidth - x + 10) : null,
      child: IgnorePointer(
        child: AppChartTooltip(title: title, entries: entries),
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<({AppLineSeries series, Color color})> seriesList;
  final ChartAxisBounds bounds;
  final List<String> xLabels;
  final double progress;
  final int? activeIndex;
  final bool showGrid;
  final String Function(double) formatter;
  final Color gridColor;
  final Color labelColor;
  final Color surfaceColor;
  final Color indicatorColor;
  final TextStyle? textStyle;

  const _LineChartPainter({
    required this.seriesList,
    required this.bounds,
    required this.xLabels,
    required this.progress,
    required this.activeIndex,
    required this.showGrid,
    required this.formatter,
    required this.gridColor,
    required this.labelColor,
    required this.surfaceColor,
    required this.indicatorColor,
    required this.textStyle,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final leftPad = size(44);
    final rightPad = size(12);
    final topPad = sizeHeight(12);
    final bottomPad = sizeHeight(26);

    final plotLeft = leftPad;
    final plotTop = topPad;
    final plotWidth = math.max(1.0, canvasSize.width - leftPad - rightPad);
    final plotHeight = math.max(1.0, canvasSize.height - topPad - bottomPad);
    final plotBottom = plotTop + plotHeight;

    final valueSpan = math.max(1e-6, bounds.max - bounds.min);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.65)
      ..strokeWidth = 1;

    // Y-axis ticks + horizontal gridlines
    for (final tick in bounds.ticks) {
      final norm = (tick - bounds.min) / valueSpan;
      final y = plotBottom - norm * plotHeight;
      if (showGrid) {
        drawChartGridLine(
          canvas,
          Offset(plotLeft, y),
          Offset(plotLeft + plotWidth, y),
          gridPaint,
          dashed: tick != bounds.min,
        );
      }

      final tp = TextPainter(
        text: TextSpan(
          text: formatter(tick),
          style: (textStyle ?? const TextStyle()).copyWith(
            color: labelColor,
            fontSize: size(10),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: leftPad - size(6));
      tp.paint(canvas, Offset(leftPad - tp.width - size(6), y - tp.height / 2));
    }

    // X-axis labels
    if (xLabels.isNotEmpty) {
      final maxLabels = math.max(2, (plotWidth / size(52)).floor());
      final step = math.max(1, (xLabels.length / maxLabels).ceil());

      for (var i = 0; i < xLabels.length; i++) {
        if (i % step != 0 && i != xLabels.length - 1) continue;
        final x = xLabels.length == 1
            ? plotLeft + plotWidth / 2
            : plotLeft + (i / (xLabels.length - 1)) * plotWidth;
        final tp = TextPainter(
          text: TextSpan(
            text: xLabels[i],
            style: (textStyle ?? const TextStyle()).copyWith(
              color: activeIndex == i ? indicatorColor : labelColor,
              fontWeight: activeIndex == i ? FontWeight.bold : FontWeight.normal,
              fontSize: size(10),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: size(56));
        final dx = (x - tp.width / 2).clamp(
          plotLeft,
          plotLeft + plotWidth - tp.width,
        );
        tp.paint(canvas, Offset(dx, plotBottom + sizeHeight(6)));
      }
    }

    // Vertical indicator line on active index
    if (activeIndex != null &&
        xLabels.isNotEmpty &&
        activeIndex! < xLabels.length) {
      final x = xLabels.length == 1
          ? plotLeft + plotWidth / 2
          : plotLeft + (activeIndex! / (xLabels.length - 1)) * plotWidth;
      final indPaint = Paint()
        ..color = indicatorColor.withValues(alpha: 0.45)
        ..strokeWidth = 1.2;
      drawChartGridLine(
        canvas,
        Offset(x, plotTop),
        Offset(x, plotBottom),
        indPaint,
        dashed: true,
      );
    }

    // Clip animated reveal from left to right
    canvas.save();
    canvas.clipRect(
      Rect.fromLTWH(
        plotLeft - size(8),
        0,
        (plotWidth + size(16)) * progress.clamp(0.0, 1.0),
        canvasSize.height,
      ),
    );

    for (final entry in seriesList) {
      final s = entry.series;
      final color = entry.color;
      final pts = <Offset>[];
      for (var i = 0; i < s.points.length; i++) {
        final x = s.points.length == 1
            ? plotLeft + plotWidth / 2
            : plotLeft + (i / (s.points.length - 1)) * plotWidth;
        final norm = (s.points[i].value - bounds.min) / valueSpan;
        final y = plotBottom - norm * plotHeight;
        pts.add(Offset(x, y));
      }

      if (pts.isEmpty) continue;

      final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
      if (s.curved && pts.length > 1) {
        for (var i = 0; i < pts.length - 1; i++) {
          final p0 = pts[i];
          final p1 = pts[i + 1];
          final ctrlX = (p0.dx + p1.dx) / 2;
          linePath.cubicTo(ctrlX, p0.dy, ctrlX, p1.dy, p1.dx, p1.dy);
        }
      } else {
        for (var i = 1; i < pts.length; i++) {
          linePath.lineTo(pts[i].dx, pts[i].dy);
        }
      }

      if (s.showArea && pts.length > 1) {
        final areaPath = Path.from(linePath)
          ..lineTo(pts.last.dx, plotBottom)
          ..lineTo(pts.first.dx, plotBottom)
          ..close();

        final areaPaint = Paint()
          ..shader = ui.Gradient.linear(
            Offset(0, plotTop),
            Offset(0, plotBottom),
            [color.withValues(alpha: 0.24), color.withValues(alpha: 0.0)],
          );
        canvas.drawPath(areaPath, areaPaint);
      }

      final linePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = s.strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      if (s.dashed) {
        for (final metric in linePath.computeMetrics()) {
          double dist = 0;
          while (dist < metric.length) {
            final next = math.min(dist + 6, metric.length);
            canvas.drawPath(metric.extractPath(dist, next), linePaint);
            dist += 11;
          }
        }
      } else {
        canvas.drawPath(linePath, linePaint);
      }

      if (s.showDots) {
        for (var i = 0; i < pts.length; i++) {
          final isActive = activeIndex == i;
          final dotRadius = isActive ? size(5) : size(3.2);
          canvas.drawCircle(pts[i], dotRadius + size(1.5), Paint()..color = surfaceColor);
          canvas.drawCircle(pts[i], dotRadius, Paint()..color = color);
        }
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.seriesList != seriesList ||
        oldDelegate.showGrid != showGrid;
  }
}

