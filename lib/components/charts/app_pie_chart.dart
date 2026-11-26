import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../theme/theme.dart';
import '../app_state_view.dart';
import 'app_chart_common.dart';

/// Satu potongan data pada [AppPieChart].
class AppPieSlice {
  final String label;
  final double value;
  final Color? color;
  final String? tooltipLabel;

  const AppPieSlice({
    required this.label,
    required this.value,
    this.color,
    this.tooltipLabel,
  });
}

/// Pie & Donut Chart interaktif berbasis CustomPainter dengan animasi sweep,
/// slice pop-out saat dipilih/hover, label persentase, konten tengah donut,
/// dan legend interaktif.
class AppPieChart extends StatefulWidget {
  final List<AppPieSlice> slices;
  final double? diameter;

  /// Rasio lubang tengah terhadap radius luar (`0.0` = Pie penuh, `0.58` = Donut).
  final double innerRadiusRatio;
  final double sliceGapDegrees;
  final bool showPercentageLabels;
  final bool showLegend;
  final bool showTooltip;
  final Widget? centerWidget;
  final String? centerTitle;
  final String? centerValue;
  final bool animateOnAppear;
  final Duration animationDuration;
  final String Function(double value)? valueFormatter;
  final bool isLoading;
  final Widget? emptyWidget;

  const AppPieChart({
    super.key,
    required this.slices,
    this.diameter,
    this.innerRadiusRatio = 0.58,
    this.sliceGapDegrees = 2.0,
    this.showPercentageLabels = true,
    this.showLegend = true,
    this.showTooltip = true,
    this.centerWidget,
    this.centerTitle,
    this.centerValue,
    this.animateOnAppear = true,
    this.animationDuration = const Duration(milliseconds: 900),
    this.valueFormatter,
    this.isLoading = false,
    this.emptyWidget,
  });

  @override
  State<AppPieChart> createState() => _AppPieChartState();
}

class _AppPieChartState extends State<AppPieChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Set<int> _hiddenSlices = {};
  int? _activeSliceIndex;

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
  void didUpdateWidget(covariant AppPieChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slices != widget.slices && widget.animateOnAppear) {
      _activeSliceIndex = null;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePointer(
    Offset localPos,
    double boxSize,
    List<({int index, AppPieSlice slice, Color color, double startAngle, double sweepAngle})> arcs,
  ) {
    if (arcs.isEmpty) return;
    final center = Offset(boxSize / 2, boxSize / 2);
    final delta = localPos - center;
    final dist = delta.distance;
    final outerR = (boxSize / 2) - size(10);
    final innerR = outerR * widget.innerRadiusRatio.clamp(0.0, 0.85);

    if (dist < innerR || dist > outerR + size(8)) {
      if (_activeSliceIndex != null) {
        setState(() => _activeSliceIndex = null);
      }
      return;
    }

    var angle = math.atan2(delta.dy, delta.dx);
    if (angle < -math.pi / 2) {
      angle += 2 * math.pi;
    }

    for (var i = 0; i < arcs.length; i++) {
      final a = arcs[i];
      if (angle >= a.startAngle && angle <= a.startAngle + a.sweepAngle) {
        if (_activeSliceIndex != i) {
          setState(() => _activeSliceIndex = i);
        }
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final resolvedDiameter = widget.diameter ?? size(210);

    if (widget.isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Center(
          child: Skeleton.leaf(
            child: Container(
              width: resolvedDiameter,
              height: resolvedDiameter,
              decoration: BoxDecoration(
                color: uiTheme.borderColor.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      );
    }

    final totalAll = widget.slices.fold<double>(
      0,
      (sum, s) => sum + math.max(0.0, s.value),
    );
    if (widget.slices.isEmpty || totalAll <= 0) {
      return widget.emptyWidget ??
          const AppEmptyState(
            title: 'Data pie chart kosong',
            description: 'Belum ada nilai positif untuk ditampilkan.',
            compact: true,
          );
    }

    final palette = defaultChartPalette(uiTheme);
    final visibleSlices = <({int index, AppPieSlice slice, Color color})>[];
    var visibleTotal = 0.0;

    for (var i = 0; i < widget.slices.length; i++) {
      final s = widget.slices[i];
      if (!_hiddenSlices.contains(i) && s.value > 0) {
        visibleSlices.add((
          index: i,
          slice: s,
          color: s.color ?? palette[i % palette.length],
        ));
        visibleTotal += s.value;
      }
    }

    final arcs = <({
      int index,
      AppPieSlice slice,
      Color color,
      double startAngle,
      double sweepAngle,
    })>[];
    var currentAngle = -math.pi / 2;
    if (visibleTotal > 0) {
      for (final item in visibleSlices) {
        final sweep = (item.slice.value / visibleTotal) * 2 * math.pi;
        arcs.add((
          index: item.index,
          slice: item.slice,
          color: item.color,
          startAngle: currentAngle,
          sweepAngle: sweep,
        ));
        currentAngle += sweep;
      }
    }

    final formatter = widget.valueFormatter ?? defaultChartValueFormatter;
    final hasCenterContent =
        widget.innerRadiusRatio > 0.25 &&
        (widget.centerWidget != null ||
            widget.centerTitle != null ||
            widget.centerValue != null);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(
          child: SizedBox(
            width: resolvedDiameter,
            height: resolvedDiameter,
            child: MouseRegion(
              onHover: (e) => _handlePointer(
                e.localPosition,
                resolvedDiameter,
                arcs,
              ),
              onExit: (_) => setState(() => _activeSliceIndex = null),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) {
                  final prev = _activeSliceIndex;
                  _handlePointer(d.localPosition, resolvedDiameter, arcs);
                  if (prev == _activeSliceIndex && prev != null) {
                    setState(() => _activeSliceIndex = null);
                  }
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (context, _) {
                        return CustomPaint(
                          size: Size(resolvedDiameter, resolvedDiameter),
                          painter: _PieChartPainter(
                            arcs: arcs,
                            totalValue: visibleTotal,
                            innerRadiusRatio: widget.innerRadiusRatio,
                            sliceGapRadians:
                                widget.sliceGapDegrees * (math.pi / 180),
                            progress: _animation.value,
                            activeIndex: _activeSliceIndex,
                            showPercentageLabels: widget.showPercentageLabels,
                            trackColor: uiTheme.borderColor.withValues(alpha: 0.3),
                            labelTextStyle: Theme.of(context).textTheme.labelSmall,
                          ),
                        );
                      },
                    ),
                    if (hasCenterContent)
                      SizedBox(
                        width: resolvedDiameter * widget.innerRadiusRatio * 0.78,
                        child: widget.centerWidget ??
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (widget.centerTitle != null)
                                  Text(
                                    widget.centerTitle!,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: uiTheme.hintColor,
                                          fontSize: size(11),
                                        ),
                                  ),
                                if (widget.centerValue != null)
                                  Text(
                                    widget.centerValue!,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: uiTheme.onBackground,
                                          fontWeight: FontWeight.bold,
                                          fontSize: size(16),
                                        ),
                                  ),
                              ],
                            ),
                      ),
                    if (widget.showTooltip &&
                        _activeSliceIndex != null &&
                        _activeSliceIndex! < arcs.length &&
                        visibleTotal > 0)
                      Positioned(
                        top: -sizeHeight(8),
                        child: IgnorePointer(
                          child: Builder(
                            builder: (_) {
                              final active = arcs[_activeSliceIndex!];
                              final pct =
                                  (active.slice.value / visibleTotal * 100)
                                      .toStringAsFixed(1);
                              return AppChartTooltip(
                                title: active.slice.label,
                                entries: [
                                  AppChartTooltipEntry(
                                    label: 'Nilai',
                                    value:
                                        '${active.slice.tooltipLabel ?? formatter(active.slice.value)} ($pct%)',
                                    color: active.color,
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (widget.showLegend) ...[
          SizedBox(height: sizeHeight(14)),
          AppChartLegend(
            items: List.generate(widget.slices.length, (i) {
              final s = widget.slices[i];
              final pct = visibleTotal > 0 && !_hiddenSlices.contains(i)
                  ? ' (${(s.value / visibleTotal * 100).toStringAsFixed(0)}%)'
                  : '';
              return AppChartLegendItem(
                label: '${s.label}$pct',
                color: s.color ?? palette[i % palette.length],
                isActive: !_hiddenSlices.contains(i),
              );
            }),
            onItemTap: (idx) {
              setState(() {
                if (_hiddenSlices.contains(idx)) {
                  _hiddenSlices.remove(idx);
                } else {
                  _hiddenSlices.add(idx);
                }
                _activeSliceIndex = null;
              });
            },
          ),
        ],
      ],
    );
  }
}

class _PieChartPainter extends CustomPainter {
  final List<
    ({
      int index,
      AppPieSlice slice,
      Color color,
      double startAngle,
      double sweepAngle,
    })
  >
  arcs;
  final double totalValue;
  final double innerRadiusRatio;
  final double sliceGapRadians;
  final double progress;
  final int? activeIndex;
  final bool showPercentageLabels;
  final Color trackColor;
  final TextStyle? labelTextStyle;

  const _PieChartPainter({
    required this.arcs,
    required this.totalValue,
    required this.innerRadiusRatio,
    required this.sliceGapRadians,
    required this.progress,
    required this.activeIndex,
    required this.showPercentageLabels,
    required this.trackColor,
    required this.labelTextStyle,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final center = Offset(canvasSize.width / 2, canvasSize.height / 2);
    final outerRadius = (math.min(canvasSize.width, canvasSize.height) / 2) - size(10);
    final innerRadius = outerRadius * innerRadiusRatio.clamp(0.0, 0.85);

    if (arcs.isEmpty || totalValue <= 0) {
      final paint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(4.0, outerRadius - innerRadius);
      canvas.drawCircle(center, (outerRadius + innerRadius) / 2, paint);
      return;
    }

    for (var i = 0; i < arcs.length; i++) {
      final arc = arcs[i];
      final isActive = activeIndex == i;
      final gap = arcs.length > 1 ? sliceGapRadians : 0.0;
      final animatedSweep = math.max(0.0, arc.sweepAngle * progress - gap);
      if (animatedSweep <= 0) continue;

      final start = arc.startAngle + gap / 2;
      final midAngle = start + animatedSweep / 2;
      final popOffset = isActive
          ? Offset(math.cos(midAngle) * size(6), math.sin(midAngle) * size(6))
          : Offset.zero;
      final sliceCenter = center + popOffset;

      final path = Path();
      if (innerRadius <= 0.5) {
        path.moveTo(sliceCenter.dx, sliceCenter.dy);
        path.arcTo(
          Rect.fromCircle(center: sliceCenter, radius: outerRadius),
          start,
          animatedSweep,
          false,
        );
        path.close();
      } else {
        path.arcTo(
          Rect.fromCircle(center: sliceCenter, radius: outerRadius),
          start,
          animatedSweep,
          true,
        );
        path.arcTo(
          Rect.fromCircle(center: sliceCenter, radius: innerRadius),
          start + animatedSweep,
          -animatedSweep,
          false,
        );
        path.close();
      }

      canvas.drawPath(
        path,
        Paint()
          ..color = arc.color
          ..style = PaintingStyle.fill,
      );

      if (showPercentageLabels &&
          progress > 0.85 &&
          arc.sweepAngle > 0.35) {
        final pct = '${(arc.slice.value / totalValue * 100).round()}%';
        final labelRadius = innerRadius <= 0.5
            ? outerRadius * 0.62
            : (outerRadius + innerRadius) / 2;
        final labelPos = sliceCenter +
            Offset(
              math.cos(midAngle) * labelRadius,
              math.sin(midAngle) * labelRadius,
            );
        final tp = TextPainter(
          text: TextSpan(
            text: pct,
            style: (labelTextStyle ?? const TextStyle()).copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size(10),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(
          canvas,
          Offset(labelPos.dx - tp.width / 2, labelPos.dy - tp.height / 2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PieChartPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.arcs != arcs ||
        oldDelegate.innerRadiusRatio != innerRadiusRatio;
  }
}

