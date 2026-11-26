import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../theme/theme.dart';
import '../app_state_view.dart';
import 'app_chart_common.dart';

/// Mode tampilan bar pada [AppBarChart].
enum AppBarChartMode { single, grouped, stacked }

/// Satu seri data pada [AppBarChart].
class AppBarSeries {
  final String name;
  final List<AppChartPoint> points;
  final Color? color;
  final List<Color>? gradientColors;

  const AppBarSeries({
    required this.name,
    required this.points,
    this.color,
    this.gradientColors,
  });
}

/// Bar Chart berbasis CustomPainter yang mendukung orientasi vertikal & horizontal,
/// mode single, grouped, dan stacked, animasi tumbuh, legend, serta tooltip interaktif.
class AppBarChart extends StatefulWidget {
  final List<AppBarSeries> series;
  final AppBarChartMode mode;
  final Axis direction;
  final double? height;
  final double? borderRadius;
  final bool showGrid;
  final bool showValues;
  final bool showLegend;
  final bool showTooltip;
  final bool animateOnAppear;
  final Duration animationDuration;
  final String Function(double value)? valueFormatter;
  final bool isLoading;
  final Widget? emptyWidget;

  const AppBarChart({
    super.key,
    required this.series,
    this.mode = AppBarChartMode.grouped,
    this.direction = Axis.vertical,
    this.height,
    this.borderRadius,
    this.showGrid = true,
    this.showValues = false,
    this.showLegend = true,
    this.showTooltip = true,
    this.animateOnAppear = true,
    this.animationDuration = const Duration(milliseconds: 800),
    this.valueFormatter,
    this.isLoading = false,
    this.emptyWidget,
  });

  @override
  State<AppBarChart> createState() => _AppBarChartState();
}

class _AppBarChartState extends State<AppBarChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Set<int> _hiddenSeries = {};
  int? _activeCategoryIndex;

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
  void didUpdateWidget(covariant AppBarChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.series != widget.series && widget.animateOnAppear) {
      _activeCategoryIndex = null;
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

  void _updateActiveCategory(Offset localPos, Size boxSize, int categoryCount) {
    if (!widget.showTooltip || categoryCount <= 0) return;

    if (widget.direction == Axis.vertical) {
      final leftPad = size(44);
      final rightPad = size(12);
      final plotW = math.max(1.0, boxSize.width - leftPad - rightPad);
      final relX = (localPos.dx - leftPad).clamp(0.0, plotW - 0.01);
      final idx = ((relX / plotW) * categoryCount)
          .floor()
          .clamp(0, categoryCount - 1);
      if (_activeCategoryIndex != idx) {
        setState(() => _activeCategoryIndex = idx);
      }
    } else {
      final topPad = sizeHeight(10);
      final bottomPad = sizeHeight(24);
      final plotH = math.max(1.0, boxSize.height - topPad - bottomPad);
      final relY = (localPos.dy - topPad).clamp(0.0, plotH - 0.01);
      final idx = ((relY / plotH) * categoryCount)
          .floor()
          .clamp(0, categoryCount - 1);
      if (_activeCategoryIndex != idx) {
        setState(() => _activeCategoryIndex = idx);
      }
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
            title: 'Data bar kosong',
            description: 'Belum ada data untuk ditampilkan pada Bar Chart.',
            compact: true,
          );
    }

    final palette = defaultChartPalette(uiTheme);
    final effectiveSeries = widget.mode == AppBarChartMode.single
        ? [widget.series.first]
        : widget.series;

    final visibleEntries = <({int index, AppBarSeries series, Color color})>[];
    for (var i = 0; i < effectiveSeries.length; i++) {
      if (!_hiddenSeries.contains(i) && effectiveSeries[i].points.isNotEmpty) {
        visibleEntries.add((
          index: i,
          series: effectiveSeries[i],
          color: effectiveSeries[i].color ?? palette[i % palette.length],
        ));
      }
    }

    var categoryCount = 0;
    List<String> categories = [];
    for (final s in effectiveSeries) {
      if (s.points.length > categoryCount) {
        categoryCount = s.points.length;
        categories = s.points.map((p) => p.label).toList();
      }
    }

    var maxVal = 0.0;
    if (widget.mode == AppBarChartMode.stacked) {
      for (var c = 0; c < categoryCount; c++) {
        var sum = 0.0;
        for (final item in visibleEntries) {
          if (c < item.series.points.length) {
            sum += math.max(0.0, item.series.points[c].value);
          }
        }
        if (sum > maxVal) maxVal = sum;
      }
    } else {
      for (final item in visibleEntries) {
        for (final pt in item.series.points) {
          if (pt.value > maxVal) maxVal = pt.value;
        }
      }
    }

    final bounds = computeChartAxisBounds(0, maxVal == 0 ? 10 : maxVal);
    final formatter = widget.valueFormatter ?? defaultChartValueFormatter;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: chartHeight,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final boxSize = Size(constraints.maxWidth, chartHeight);
              return MouseRegion(
                onHover: (e) => _updateActiveCategory(
                  e.localPosition,
                  boxSize,
                  categoryCount,
                ),
                onExit: (_) => setState(() => _activeCategoryIndex = null),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapDown: (d) => _updateActiveCategory(
                    d.localPosition,
                    boxSize,
                    categoryCount,
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedBuilder(
                        animation: _animation,
                        builder: (context, _) {
                          return CustomPaint(
                            size: boxSize,
                            painter: _BarChartPainter(
                              seriesList: visibleEntries
                                  .map((e) => (series: e.series, color: e.color))
                                  .toList(),
                              mode: widget.mode,
                              direction: widget.direction,
                              categories: categories,
                              bounds: bounds,
                              progress: _animation.value,
                              activeIndex: _activeCategoryIndex,
                              radius: widget.borderRadius ?? size(6),
                              showGrid: widget.showGrid,
                              showValues: widget.showValues,
                              formatter: formatter,
                              gridColor: uiTheme.borderColor,
                              labelColor: uiTheme.hintColor,
                              valueColor: uiTheme.onSurface,
                              highlightBgColor:
                                  uiTheme.primary.withValues(alpha: 0.06),
                              textStyle: Theme.of(context).textTheme.labelSmall,
                            ),
                          );
                        },
                      ),
                      if (widget.showTooltip &&
                          _activeCategoryIndex != null &&
                          _activeCategoryIndex! < categoryCount &&
                          visibleEntries.isNotEmpty)
                        _buildTooltip(
                          boxSize,
                          categoryCount,
                          categories[_activeCategoryIndex!],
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
        if (widget.showLegend &&
            widget.mode != AppBarChartMode.single &&
            effectiveSeries.length > 1) ...[
          SizedBox(height: sizeHeight(12)),
          AppChartLegend(
            items: List.generate(effectiveSeries.length, (i) {
              final s = effectiveSeries[i];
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
                _activeCategoryIndex = null;
              });
            },
          ),
        ],
      ],
    );
  }

  Widget _buildTooltip(
    Size boxSize,
    int categoryCount,
    String title,
    List<({int index, AppBarSeries series, Color color})> visibleEntries,
    String Function(double) formatter,
  ) {
    final idx = _activeCategoryIndex!;
    final entries = <AppChartTooltipEntry>[];
    for (final item in visibleEntries) {
      if (idx < item.series.points.length) {
        final pt = item.series.points[idx];
        entries.add(
          AppChartTooltipEntry(
            label: item.series.name,
            value: pt.tooltipLabel ?? formatter(pt.value),
            color: pt.color ?? item.color,
          ),
        );
      }
    }

    final placeLeft = widget.direction == Axis.vertical
        ? idx >= (categoryCount / 2)
        : true;
    return Positioned(
      top: sizeHeight(4),
      left: placeLeft ? size(48) : null,
      right: placeLeft ? null : size(12),
      child: IgnorePointer(
        child: AppChartTooltip(title: title, entries: entries),
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<({AppBarSeries series, Color color})> seriesList;
  final AppBarChartMode mode;
  final Axis direction;
  final List<String> categories;
  final ChartAxisBounds bounds;
  final double progress;
  final int? activeIndex;
  final double radius;
  final bool showGrid;
  final bool showValues;
  final String Function(double) formatter;
  final Color gridColor;
  final Color labelColor;
  final Color valueColor;
  final Color highlightBgColor;
  final TextStyle? textStyle;

  const _BarChartPainter({
    required this.seriesList,
    required this.mode,
    required this.direction,
    required this.categories,
    required this.bounds,
    required this.progress,
    required this.activeIndex,
    required this.radius,
    required this.showGrid,
    required this.showValues,
    required this.formatter,
    required this.gridColor,
    required this.labelColor,
    required this.valueColor,
    required this.highlightBgColor,
    required this.textStyle,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    if (direction == Axis.vertical) {
      _paintVertical(canvas, canvasSize);
    } else {
      _paintHorizontal(canvas, canvasSize);
    }
  }

  void _paintVertical(Canvas canvas, Size canvasSize) {
    final leftPad = size(44);
    final rightPad = size(12);
    final topPad = sizeHeight(16);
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

    if (categories.isEmpty || seriesList.isEmpty) return;
    final catSlotWidth = plotWidth / categories.length;

    for (var c = 0; c < categories.length; c++) {
      final slotLeft = plotLeft + c * catSlotWidth;

      if (activeIndex == c) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(slotLeft + 2, plotTop, catSlotWidth - 4, plotHeight),
            Radius.circular(size(6)),
          ),
          Paint()..color = highlightBgColor,
        );
      }

      // X category label
      final labelTp = TextPainter(
        text: TextSpan(
          text: categories[c],
          style: (textStyle ?? const TextStyle()).copyWith(
            color: activeIndex == c ? valueColor : labelColor,
            fontWeight: activeIndex == c ? FontWeight.bold : FontWeight.normal,
            fontSize: size(10),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: catSlotWidth);
      labelTp.paint(
        canvas,
        Offset(slotLeft + (catSlotWidth - labelTp.width) / 2, plotBottom + sizeHeight(6)),
      );

      if (mode == AppBarChartMode.stacked) {
        final barWidth = math.min(size(30), catSlotWidth * 0.56);
        final barLeft = slotLeft + (catSlotWidth - barWidth) / 2;
        var currentBottom = plotBottom;

        final nonZeroIndices = <int>[];
        for (var sIdx = 0; sIdx < seriesList.length; sIdx++) {
          if (c < seriesList[sIdx].series.points.length &&
              seriesList[sIdx].series.points[c].value > 0) {
            nonZeroIndices.add(sIdx);
          }
        }
        final topSeriesIdx = nonZeroIndices.isNotEmpty ? nonZeroIndices.last : -1;

        var totalVal = 0.0;
        for (var sIdx = 0; sIdx < seriesList.length; sIdx++) {
          final s = seriesList[sIdx].series;
          if (c >= s.points.length) continue;
          final pt = s.points[c];
          final v = math.max(0.0, pt.value);
          totalVal += v;
          final segHeight = (v / valueSpan) * plotHeight * progress;
          if (segHeight <= 0) continue;

          final rect = Rect.fromLTWH(
            barLeft,
            currentBottom - segHeight,
            barWidth,
            segHeight,
          );
          final isTop = sIdx == topSeriesIdx;
          final rRect = RRect.fromRectAndCorners(
            rect,
            topLeft: isTop ? Radius.circular(radius) : Radius.zero,
            topRight: isTop ? Radius.circular(radius) : Radius.zero,
          );
          final paint = _buildBarPaint(
            rect,
            pt.color ?? seriesList[sIdx].color,
            s.gradientColors,
            Axis.vertical,
          );
          canvas.drawRRect(rRect, paint);
          currentBottom -= segHeight;
        }

        if (showValues && progress > 0.8) {
          _drawValueLabel(
            canvas,
            formatter(totalVal),
            Offset(slotLeft + catSlotWidth / 2, currentBottom - sizeHeight(14)),
          );
        }
      } else {
        final groupWidth = catSlotWidth * 0.72;
        final barCount = seriesList.length;
        final gap = barCount > 1 ? size(4) : 0.0;
        final barWidth = math.min(
          size(28),
          (groupWidth - gap * (barCount - 1)) / barCount,
        );
        final totalGroupW = barWidth * barCount + gap * (barCount - 1);
        final startX = slotLeft + (catSlotWidth - totalGroupW) / 2;

        for (var sIdx = 0; sIdx < barCount; sIdx++) {
          final s = seriesList[sIdx].series;
          if (c >= s.points.length) continue;
          final pt = s.points[c];
          final v = math.max(0.0, pt.value);
          final barH = (v / valueSpan) * plotHeight * progress;
          final barX = startX + sIdx * (barWidth + gap);
          final rect = Rect.fromLTWH(
            barX,
            plotBottom - barH,
            barWidth,
            barH,
          );
          final rRect = RRect.fromRectAndCorners(
            rect,
            topLeft: Radius.circular(radius),
            topRight: Radius.circular(radius),
          );
          final paint = _buildBarPaint(
            rect,
            pt.color ?? seriesList[sIdx].color,
            s.gradientColors,
            Axis.vertical,
          );
          canvas.drawRRect(rRect, paint);

          if (showValues && progress > 0.8) {
            _drawValueLabel(
              canvas,
              formatter(v),
              Offset(barX + barWidth / 2, plotBottom - barH - sizeHeight(14)),
            );
          }
        }
      }
    }
  }

  void _paintHorizontal(Canvas canvas, Size canvasSize) {
    final leftPad = size(74);
    final rightPad = size(24);
    final topPad = sizeHeight(10);
    final bottomPad = sizeHeight(24);

    final plotLeft = leftPad;
    final plotTop = topPad;
    final plotWidth = math.max(1.0, canvasSize.width - leftPad - rightPad);
    final plotHeight = math.max(1.0, canvasSize.height - topPad - bottomPad);
    final plotBottom = plotTop + plotHeight;
    final valueSpan = math.max(1e-6, bounds.max - bounds.min);

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.65)
      ..strokeWidth = 1;

    for (final tick in bounds.ticks) {
      final norm = (tick - bounds.min) / valueSpan;
      final x = plotLeft + norm * plotWidth;
      if (showGrid) {
        drawChartGridLine(
          canvas,
          Offset(x, plotTop),
          Offset(x, plotBottom),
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
      )..layout(maxWidth: size(50));
      tp.paint(canvas, Offset(x - tp.width / 2, plotBottom + sizeHeight(6)));
    }

    if (categories.isEmpty || seriesList.isEmpty) return;
    final slotHeight = plotHeight / categories.length;

    for (var c = 0; c < categories.length; c++) {
      final slotTop = plotTop + c * slotHeight;

      if (activeIndex == c) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(plotLeft, slotTop + 2, plotWidth, slotHeight - 4),
            Radius.circular(size(6)),
          ),
          Paint()..color = highlightBgColor,
        );
      }

      final catTp = TextPainter(
        text: TextSpan(
          text: categories[c],
          style: (textStyle ?? const TextStyle()).copyWith(
            color: activeIndex == c ? valueColor : labelColor,
            fontWeight: activeIndex == c ? FontWeight.bold : FontWeight.normal,
            fontSize: size(11),
          ),
        ),
        maxLines: 1,
        ellipsis: '…',
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: leftPad - size(10));
      catTp.paint(
        canvas,
        Offset(leftPad - catTp.width - size(8), slotTop + (slotHeight - catTp.height) / 2),
      );

      final barCount = mode == AppBarChartMode.stacked ? 1 : seriesList.length;
      final groupHeight = slotHeight * 0.68;
      final gap = barCount > 1 ? sizeHeight(3) : 0.0;
      final barHeight = math.min(
        sizeHeight(22),
        (groupHeight - gap * (barCount - 1)) / barCount,
      );
      final totalGroupH = barHeight * barCount + gap * (barCount - 1);
      final startY = slotTop + (slotHeight - totalGroupH) / 2;

      if (mode == AppBarChartMode.stacked) {
        var currentLeft = plotLeft;
        final nonZero = <int>[];
        for (var i = 0; i < seriesList.length; i++) {
          if (c < seriesList[i].series.points.length &&
              seriesList[i].series.points[c].value > 0) {
            nonZero.add(i);
          }
        }
        final endIdx = nonZero.isNotEmpty ? nonZero.last : -1;

        for (var sIdx = 0; sIdx < seriesList.length; sIdx++) {
          final s = seriesList[sIdx].series;
          if (c >= s.points.length) continue;
          final pt = s.points[c];
          final v = math.max(0.0, pt.value);
          final segW = (v / valueSpan) * plotWidth * progress;
          if (segW <= 0) continue;

          final rect = Rect.fromLTWH(currentLeft, startY, segW, barHeight);
          final isEnd = sIdx == endIdx;
          final rRect = RRect.fromRectAndCorners(
            rect,
            topRight: isEnd ? Radius.circular(radius) : Radius.zero,
            bottomRight: isEnd ? Radius.circular(radius) : Radius.zero,
          );
          canvas.drawRRect(
            rRect,
            _buildBarPaint(
              rect,
              pt.color ?? seriesList[sIdx].color,
              s.gradientColors,
              Axis.horizontal,
            ),
          );
          currentLeft += segW;
        }
      } else {
        for (var sIdx = 0; sIdx < seriesList.length; sIdx++) {
          final s = seriesList[sIdx].series;
          if (c >= s.points.length) continue;
          final pt = s.points[c];
          final v = math.max(0.0, pt.value);
          final barW = (v / valueSpan) * plotWidth * progress;
          final barY = startY + sIdx * (barHeight + gap);
          final rect = Rect.fromLTWH(plotLeft, barY, barW, barHeight);
          final rRect = RRect.fromRectAndCorners(
            rect,
            topRight: Radius.circular(radius),
            bottomRight: Radius.circular(radius),
          );
          canvas.drawRRect(
            rRect,
            _buildBarPaint(
              rect,
              pt.color ?? seriesList[sIdx].color,
              s.gradientColors,
              Axis.horizontal,
            ),
          );
          if (showValues && progress > 0.8) {
            _drawValueLabel(
              canvas,
              formatter(v),
              Offset(plotLeft + barW + size(16), barY + barHeight / 2 - sizeHeight(6)),
            );
          }
        }
      }
    }
  }

  Paint _buildBarPaint(
    Rect rect,
    Color color,
    List<Color>? gradientColors,
    Axis axis,
  ) {
    final paint = Paint()..style = PaintingStyle.fill;
    if (gradientColors != null && gradientColors.length >= 2) {
      paint.shader = ui.Gradient.linear(
        axis == Axis.vertical ? rect.bottomCenter : rect.centerLeft,
        axis == Axis.vertical ? rect.topCenter : rect.centerRight,
        gradientColors,
      );
    } else {
      paint.color = color;
    }
    return paint;
  }

  void _drawValueLabel(Canvas canvas, String text, Offset centerTop) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: (textStyle ?? const TextStyle()).copyWith(
          color: valueColor,
          fontSize: size(10),
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(centerTop.dx - tp.width / 2, centerTop.dy));
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.seriesList != seriesList ||
        oldDelegate.mode != mode ||
        oldDelegate.direction != direction;
  }
}

