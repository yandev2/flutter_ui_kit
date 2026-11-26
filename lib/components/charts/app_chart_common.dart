import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../../theme/theme.dart';

/// Satu titik data dasar untuk chart kategori/seri.
class AppChartPoint {
  final String label;
  final double value;
  final Color? color;
  final String? tooltipLabel;

  const AppChartPoint({
    required this.label,
    required this.value,
    this.color,
    this.tooltipLabel,
  });
}

/// Item pada [AppChartLegend].
class AppChartLegendItem {
  final String label;
  final Color color;
  final bool isActive;

  const AppChartLegendItem({
    required this.label,
    required this.color,
    this.isActive = true,
  });
}

/// Palet warna default chart yang selaras dengan [UIComponentTheme].
List<Color> defaultChartPalette(UIComponentTheme uiTheme) => [
  uiTheme.primary,
  uiTheme.success,
  uiTheme.warning,
  uiTheme.info,
  uiTheme.danger,
  uiTheme.secondary,
];

/// Formatter angka ringkas default untuk label sumbu dan tooltip chart.
String defaultChartValueFormatter(double value) {
  final abs = value.abs();
  if (abs >= 1000000000) {
    return '${(value / 1000000000).toStringAsFixed(1)}B';
  }
  if (abs >= 1000000) {
    return '${(value / 1000000).toStringAsFixed(1)}M';
  }
  if (abs >= 1000) {
    final k = value / 1000;
    return k == k.roundToDouble()
        ? '${k.toInt()}K'
        : '${k.toStringAsFixed(1)}K';
  }
  if (value == value.roundToDouble()) {
    return value.toInt().toString();
  }
  return value.toStringAsFixed(1);
}

/// Hasil kalkulasi batas sumbu chart yang rapi (*nice ticks*).
class ChartAxisBounds {
  final double min;
  final double max;
  final List<double> ticks;

  const ChartAxisBounds({
    required this.min,
    required this.max,
    required this.ticks,
  });
}

double _niceNumber(double range, bool round) {
  if (range <= 0) return 1;
  final exponent = (math.log(range) / math.ln10).floor();
  final fraction = range / math.pow(10, exponent);
  double niceFraction;
  if (round) {
    if (fraction < 1.5) {
      niceFraction = 1;
    } else if (fraction < 3) {
      niceFraction = 2;
    } else if (fraction < 7) {
      niceFraction = 5;
    } else {
      niceFraction = 10;
    }
  } else {
    if (fraction <= 1) {
      niceFraction = 1;
    } else if (fraction <= 2) {
      niceFraction = 2;
    } else if (fraction <= 5) {
      niceFraction = 5;
    } else {
      niceFraction = 10;
    }
  }
  return niceFraction * math.pow(10, exponent);
}

/// Menghitung rentang sumbu dan daftar nilai tick yang bersih secara otomatis.
ChartAxisBounds computeChartAxisBounds(
  double rawMin,
  double rawMax, {
  int tickCount = 5,
  bool includeZero = true,
}) {
  var minV = includeZero ? math.min(0.0, rawMin) : rawMin;
  var maxV = includeZero ? math.max(0.0, rawMax) : rawMax;

  if ((maxV - minV).abs() < 1e-9) {
    if (maxV == 0) {
      maxV = 10;
    } else if (maxV > 0) {
      minV = includeZero ? 0 : maxV * 0.8;
      maxV = maxV * 1.2;
    } else {
      minV = minV * 1.2;
      maxV = includeZero ? 0 : maxV * 0.8;
    }
  }

  final range = _niceNumber(maxV - minV, false);
  final step = _niceNumber(range / math.max(1, tickCount - 1), true);
  final niceMin = (minV / step).floor() * step;
  final niceMax = (maxV / step).ceil() * step;

  final ticks = <double>[];
  var current = niceMin;
  var guard = 0;
  while (current <= niceMax + step * 0.001 && guard < 20) {
    ticks.add(current.abs() < 1e-9 ? 0.0 : current);
    current += step;
    guard++;
  }

  if (ticks.length < 2) {
    return const ChartAxisBounds(min: 0, max: 10, ticks: [0, 5, 10]);
  }
  return ChartAxisBounds(min: ticks.first, max: ticks.last, ticks: ticks);
}

/// Menggambar garis horizontal/vertikal solid atau putus-putus pada canvas chart.
void drawChartGridLine(
  Canvas canvas,
  Offset start,
  Offset end,
  Paint paint, {
  bool dashed = true,
  double dashWidth = 4,
  double dashSpace = 4,
}) {
  if (!dashed) {
    canvas.drawLine(start, end, paint);
    return;
  }

  final delta = end - start;
  final distance = delta.distance;
  if (distance <= 0) return;

  final direction = delta / distance;
  double current = 0;
  while (current < distance) {
    final next = math.min(current + dashWidth, distance);
    canvas.drawLine(
      start + direction * current,
      start + direction * next,
      paint,
    );
    current += dashWidth + dashSpace;
  }
}

/// Legend interaktif chart dengan dukungan klik untuk toggle visibilitas seri.
class AppChartLegend extends StatelessWidget {
  final List<AppChartLegendItem> items;
  final ValueChanged<int>? onItemTap;
  final WrapAlignment alignment;

  const AppChartLegend({
    super.key,
    required this.items,
    this.onItemTap,
    this.alignment = WrapAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);

    return Wrap(
      spacing: size(14),
      runSpacing: sizeHeight(6),
      alignment: alignment,
      children: List.generate(items.length, (index) {
        final item = items[index];
        return GestureDetector(
          onTap: onItemTap != null ? () => onItemTap!(index) : null,
          behavior: HitTestBehavior.opaque,
          child: Opacity(
            opacity: item.isActive ? 1.0 : 0.4,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: size(10),
                  height: size(10),
                  decoration: BoxDecoration(
                    color: item.color,
                    borderRadius: BorderRadius.circular(size(3)),
                  ),
                ),
                SizedBox(width: size(6)),
                Text(
                  item.label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: uiTheme.onSurface,
                    fontSize: size(12),
                    fontWeight: FontWeight.w500,
                    decoration: item.isActive
                        ? TextDecoration.none
                        : TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

/// Baris entri di dalam [AppChartTooltip].
class AppChartTooltipEntry {
  final String label;
  final String value;
  final Color color;

  const AppChartTooltipEntry({
    required this.label,
    required this.value,
    required this.color,
  });
}

/// Kartu tooltip mengambang bertema [UIComponentTheme] untuk semua chart.
class AppChartTooltip extends StatelessWidget {
  final String title;
  final List<AppChartTooltipEntry> entries;

  const AppChartTooltip({
    super.key,
    required this.title,
    required this.entries,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);

    return Container(
      constraints: BoxConstraints(maxWidth: size(190)),
      padding: EdgeInsets.symmetric(
        horizontal: size(10),
        vertical: sizeHeight(8),
      ),
      decoration: BoxDecoration(
        color: uiTheme.surface,
        borderRadius: BorderRadius.circular(size(10)),
        border: Border.all(color: uiTheme.borderColor),
        boxShadow: [
          BoxShadow(
            color: uiTheme.shadowColor.withValues(alpha: 0.14),
            blurRadius: size(12),
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelSmall?.copyWith(
              color: uiTheme.hintColor,
              fontWeight: FontWeight.w600,
              fontSize: size(11),
            ),
          ),
          SizedBox(height: sizeHeight(4)),
          ...entries.map(
            (entry) => Padding(
              padding: EdgeInsets.only(top: sizeHeight(2)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: size(8),
                    height: size(8),
                    decoration: BoxDecoration(
                      color: entry.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: size(6)),
                  Flexible(
                    child: Text(
                      '${entry.label}: ',
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: uiTheme.onSurface,
                        fontSize: size(11),
                      ),
                    ),
                  ),
                  Text(
                    entry.value,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: uiTheme.onBackground,
                      fontWeight: FontWeight.bold,
                      fontSize: size(11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

