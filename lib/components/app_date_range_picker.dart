import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';
import 'app_date_picker.dart';

DateTime _rangeDateOnly(DateTime date) =>
    DateTime(date.year, date.month, date.day);

bool _isRangeDateInBounds(DateTime date, DateTime? minDate, DateTime? maxDate) {
  final d = _rangeDateOnly(date);
  if (minDate != null && d.isBefore(_rangeDateOnly(minDate))) return false;
  if (maxDate != null && d.isAfter(_rangeDateOnly(maxDate))) return false;
  return true;
}

bool _hasSelectableDayInRangeMonth(
  DateTime month,
  DateTime? minDate,
  DateTime? maxDate,
) {
  final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
  for (var day = 1; day <= daysInMonth; day++) {
    if (_isRangeDateInBounds(
      DateTime(month.year, month.month, day),
      minDate,
      maxDate,
    )) {
      return true;
    }
  }
  return false;
}

/// Pemilih rentang tanggal (*Date Range Picker*) bergaya popup kalender
/// yang konsisten dengan [AppDatePicker].
class AppDateRangePicker extends StatefulWidget {
  final String? title;
  final DateTimeRange? value;
  final ValueChanged<DateTimeRange?> onChanged;
  final String? hint;
  final HeroIcons? prefixIcon;
  final bool isLoading;
  final DateTime? minDate;
  final DateTime? maxDate;
  final bool readOnly;
  final bool hideSuffixIcon;
  final bool showQuickPresets;

  final double? titleSize;
  final double? textSize;
  final double? hintSize;
  final Color? fillColor;
  final String Function(DateTimeRange)? formatResult;
  final Color? confirmTextColor;
  final Color? unselectedConfirmTextColor;

  const AppDateRangePicker({
    super.key,
    this.title,
    this.value,
    required this.onChanged,
    this.hint,
    this.prefixIcon,
    this.isLoading = false,
    this.minDate,
    this.maxDate,
    this.readOnly = false,
    this.hideSuffixIcon = false,
    this.showQuickPresets = true,
    this.titleSize,
    this.textSize,
    this.hintSize,
    this.fillColor,
    this.formatResult,
    this.confirmTextColor,
    this.unselectedConfirmTextColor,
  });

  @override
  State<AppDateRangePicker> createState() => _AppDateRangePickerState();
}

class _AppDateRangePickerState extends State<AppDateRangePicker> {
  bool _isOpen = false;

  bool get _isInteractive => !widget.readOnly && !widget.isLoading;

  String _formatDateShort(DateTime d) {
    final m = AppDatePicker.monthNames[d.month - 1].substring(0, 3);
    return '${d.day.toString().padLeft(2, '0')} $m ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final displayValue = widget.value != null
        ? (widget.formatResult != null
              ? widget.formatResult!(widget.value!)
              : '${_formatDateShort(widget.value!.start)} - ${_formatDateShort(widget.value!.end)}')
        : null;

    final borderColor = widget.readOnly
        ? uiTheme.borderColor.withValues(alpha: 0.6)
        : (_isOpen ? uiTheme.primary : uiTheme.borderColor);
    final contentOpacity = widget.readOnly ? 0.5 : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null) ...[
          Text(
            widget.title!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontSize: widget.titleSize ?? size(14),
              color: uiTheme.onBackground,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: sizeHeight(8)),
        ],
        PopupMenuButton<DateTimeRange?>(
          enabled: _isInteractive,
          onOpened: _isInteractive ? () => setState(() => _isOpen = true) : null,
          onCanceled: () => setState(() => _isOpen = false),
          onSelected: _isInteractive
              ? (val) {
                  setState(() => _isOpen = false);
                  widget.onChanged(val);
                }
              : null,
          position: PopupMenuPosition.under,
          offset: Offset(0, sizeHeight(8)),
          color: uiTheme.surface,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(size(16)),
            side: BorderSide(color: uiTheme.borderColor, width: size(1)),
          ),
          constraints: BoxConstraints(minWidth: size(320), maxWidth: size(370)),
          itemBuilder: (context) => [
            PopupMenuItem<DateTimeRange?>(
              enabled: false,
              padding: EdgeInsets.zero,
              child: _RangeCalendarPopup(
                initialRange: widget.value,
                minDate: widget.minDate,
                maxDate: widget.maxDate,
                showQuickPresets: widget.showQuickPresets,
                confirmTextColor: widget.confirmTextColor,
                unselectedConfirmTextColor: widget.unselectedConfirmTextColor,
              ),
            ),
          ],
          child: Opacity(
            opacity: contentOpacity,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: appFieldMinHeight()),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: appFieldHorizontalPadding(),
                  vertical: appFieldVerticalPadding(),
                ),
                decoration: BoxDecoration(
                  color: widget.fillColor ?? uiTheme.background,
                  borderRadius: BorderRadius.circular(size(8)),
                  border: Border.all(color: borderColor, width: size(1)),
                ),
                child: Row(
                  children: [
                    if (widget.prefixIcon != null) ...[
                      HeroIcon(
                        widget.prefixIcon!,
                        color: _isOpen && _isInteractive
                            ? uiTheme.primary
                            : uiTheme.hintColor,
                        size: size(20),
                      ),
                      SizedBox(width: size(12)),
                    ],
                    Expanded(
                      child: Text(
                        displayValue ?? widget.hint ?? '',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: widget.textSize ?? size(14),
                          color: displayValue == null
                              ? uiTheme.hintColor
                              : uiTheme.onBackground,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (widget.isLoading)
                      SizedBox(
                        width: size(16),
                        height: size(16),
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: uiTheme.primary,
                        ),
                      )
                    else if (!widget.hideSuffixIcon)
                      HeroIcon(
                        HeroIcons.calendarDateRange,
                        color: _isOpen && _isInteractive
                            ? uiTheme.primary
                            : uiTheme.hintColor,
                        size: size(20),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RangeCalendarPopup extends StatefulWidget {
  final DateTimeRange? initialRange;
  final DateTime? minDate;
  final DateTime? maxDate;
  final bool showQuickPresets;
  final Color? confirmTextColor;
  final Color? unselectedConfirmTextColor;

  const _RangeCalendarPopup({
    this.initialRange,
    this.minDate,
    this.maxDate,
    required this.showQuickPresets,
    this.confirmTextColor,
    this.unselectedConfirmTextColor,
  });

  @override
  State<_RangeCalendarPopup> createState() => _RangeCalendarPopupState();
}

class _RangeCalendarPopupState extends State<_RangeCalendarPopup> {
  late DateTime currentMonth;
  DateTime? startDate;
  DateTime? endDate;

  static const List<String> _weekDays = [
    'Su',
    'Mo',
    'Tu',
    'We',
    'Th',
    'Fr',
    'Sa',
  ];

  @override
  void initState() {
    super.initState();
    startDate = widget.initialRange != null
        ? _rangeDateOnly(widget.initialRange!.start)
        : null;
    endDate = widget.initialRange != null
        ? _rangeDateOnly(widget.initialRange!.end)
        : null;
    final anchor = startDate ?? DateTime.now();
    currentMonth = DateTime(anchor.year, anchor.month);
  }

  bool get _canGoPrevMonth => _hasSelectableDayInRangeMonth(
    DateTime(currentMonth.year, currentMonth.month - 1),
    widget.minDate,
    widget.maxDate,
  );

  bool get _canGoNextMonth => _hasSelectableDayInRangeMonth(
    DateTime(currentMonth.year, currentMonth.month + 1),
    widget.minDate,
    widget.maxDate,
  );

  bool get _canConfirm {
    if (startDate == null || endDate == null) return false;
    return _isRangeDateInBounds(startDate!, widget.minDate, widget.maxDate) &&
        _isRangeDateInBounds(endDate!, widget.minDate, widget.maxDate);
  }

  void _onDayTap(DateTime date) {
    final d = _rangeDateOnly(date);
    setState(() {
      if (startDate == null || (startDate != null && endDate != null)) {
        startDate = d;
        endDate = null;
      } else if (d.isBefore(startDate!)) {
        endDate = startDate;
        startDate = d;
      } else {
        endDate = d;
      }
    });
  }

  void _applyPreset(DateTime start, DateTime end) {
    var s = _rangeDateOnly(start);
    var e = _rangeDateOnly(end);
    if (widget.minDate != null && s.isBefore(_rangeDateOnly(widget.minDate!))) {
      s = _rangeDateOnly(widget.minDate!);
    }
    if (widget.maxDate != null && e.isAfter(_rangeDateOnly(widget.maxDate!))) {
      e = _rangeDateOnly(widget.maxDate!);
    }
    if (e.isBefore(s)) return;
    setState(() {
      startDate = s;
      endDate = e;
      currentMonth = DateTime(s.year, s.month);
    });
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final textTheme = Theme.of(context).textTheme;

    final daysInMonth = DateTime(
      currentMonth.year,
      currentMonth.month + 1,
      0,
    ).day;
    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final emptyStart =
        firstDayOfMonth.weekday == 7 ? 0 : firstDayOfMonth.weekday;
    final daysInPrevMonth = DateTime(
      currentMonth.year,
      currentMonth.month,
      0,
    ).day;
    final totalCells = ((emptyStart + daysInMonth) / 7).ceil() * 7;

    final now = _rangeDateOnly(DateTime.now());
    final selectedBtnTextColor = widget.confirmTextColor ?? Colors.white;
    final unselectedBtnTextColor =
        widget.unselectedConfirmTextColor ?? uiTheme.onSurface;

    return Container(
      padding: EdgeInsets.all(size(16)),
      width: size(328),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showQuickPresets) ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _PresetPill(
                    label: 'Hari Ini',
                    onTap: () => _applyPreset(now, now),
                  ),
                  SizedBox(width: size(6)),
                  _PresetPill(
                    label: '7 Hari',
                    onTap: () => _applyPreset(
                      now.subtract(const Duration(days: 6)),
                      now,
                    ),
                  ),
                  SizedBox(width: size(6)),
                  _PresetPill(
                    label: '30 Hari',
                    onTap: () => _applyPreset(
                      now.subtract(const Duration(days: 29)),
                      now,
                    ),
                  ),
                  SizedBox(width: size(6)),
                  _PresetPill(
                    label: 'Bulan Ini',
                    onTap: () => _applyPreset(
                      DateTime(now.year, now.month, 1),
                      DateTime(now.year, now.month + 1, 0),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: sizeHeight(12)),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${AppDatePicker.monthNames[currentMonth.month - 1]} ${currentMonth.year}',
                style: textTheme.titleSmall?.copyWith(
                  fontSize: size(15),
                  fontWeight: FontWeight.bold,
                  color: uiTheme.onSurface,
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: _canGoPrevMonth
                        ? () => setState(() {
                            currentMonth = DateTime(
                              currentMonth.year,
                              currentMonth.month - 1,
                            );
                          })
                        : null,
                    borderRadius: BorderRadius.circular(size(8)),
                    child: Container(
                      padding: EdgeInsets.all(size(6)),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _canGoPrevMonth
                              ? uiTheme.borderColor
                              : uiTheme.borderColor.withValues(alpha: 0.4),
                        ),
                        borderRadius: BorderRadius.circular(size(8)),
                      ),
                      child: HeroIcon(
                        HeroIcons.chevronLeft,
                        size: size(16),
                        color: _canGoPrevMonth
                            ? uiTheme.onSurface
                            : uiTheme.disabledColor,
                      ),
                    ),
                  ),
                  SizedBox(width: size(8)),
                  InkWell(
                    onTap: _canGoNextMonth
                        ? () => setState(() {
                            currentMonth = DateTime(
                              currentMonth.year,
                              currentMonth.month + 1,
                            );
                          })
                        : null,
                    borderRadius: BorderRadius.circular(size(8)),
                    child: Container(
                      padding: EdgeInsets.all(size(6)),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _canGoNextMonth
                              ? uiTheme.borderColor
                              : uiTheme.borderColor.withValues(alpha: 0.4),
                        ),
                        borderRadius: BorderRadius.circular(size(8)),
                      ),
                      child: HeroIcon(
                        HeroIcons.chevronRight,
                        size: size(16),
                        color: _canGoNextMonth
                            ? uiTheme.onSurface
                            : uiTheme.disabledColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: sizeHeight(12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _weekDays
                .map(
                  (d) => Expanded(
                    child: Center(
                      child: Text(
                        d,
                        style: textTheme.bodySmall?.copyWith(
                          color: uiTheme.hintColor,
                          fontWeight: FontWeight.w600,
                          fontSize: size(12),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          SizedBox(height: sizeHeight(6)),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 0,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              int dayNum;
              bool isCurrentMonth = true;
              DateTime cellDate;

              if (index < emptyStart) {
                dayNum = daysInPrevMonth - emptyStart + index + 1;
                isCurrentMonth = false;
                cellDate = DateTime(
                  currentMonth.year,
                  currentMonth.month - 1,
                  dayNum,
                );
              } else if (index >= emptyStart + daysInMonth) {
                dayNum = index - (emptyStart + daysInMonth) + 1;
                isCurrentMonth = false;
                cellDate = DateTime(
                  currentMonth.year,
                  currentMonth.month + 1,
                  dayNum,
                );
              } else {
                dayNum = index - emptyStart + 1;
                cellDate = DateTime(
                  currentMonth.year,
                  currentMonth.month,
                  dayNum,
                );
              }

              final normalized = _rangeDateOnly(cellDate);
              final isEnabled =
                  isCurrentMonth &&
                  _isRangeDateInBounds(
                    normalized,
                    widget.minDate,
                    widget.maxDate,
                  );

              final isStart =
                  startDate != null && normalized == _rangeDateOnly(startDate!);
              final isEnd =
                  endDate != null && normalized == _rangeDateOnly(endDate!);
              final isInBetween =
                  startDate != null &&
                  endDate != null &&
                  normalized.isAfter(startDate!) &&
                  normalized.isBefore(endDate!);
              final isEndpoint = isStart || isEnd;

              return GestureDetector(
                onTap: isEnabled ? () => _onDayTap(normalized) : null,
                child: Container(
                  decoration: BoxDecoration(
                    color: isInBetween
                        ? uiTheme.primary.withValues(alpha: 0.14)
                        : Colors.transparent,
                    borderRadius: isInBetween
                        ? BorderRadius.zero
                        : BorderRadius.circular(size(8)),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: size(34),
                    height: size(34),
                    decoration: BoxDecoration(
                      color: isEndpoint ? uiTheme.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(size(8)),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$dayNum',
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: size(13),
                        fontWeight:
                            isEndpoint ? FontWeight.bold : FontWeight.normal,
                        color: !isCurrentMonth || !isEnabled
                            ? uiTheme.disabledColor.withValues(alpha: 0.5)
                            : isEndpoint
                            ? uiTheme.onPrimary
                            : uiTheme.onSurface,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: sizeHeight(12)),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      startDate = null;
                      endDate = null;
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: uiTheme.onSurface,
                    side: BorderSide(color: uiTheme.borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(size(8)),
                    ),
                    padding: EdgeInsets.symmetric(vertical: sizeHeight(10)),
                  ),
                  child: Text('Reset', style: TextStyle(fontSize: size(13))),
                ),
              ),
              SizedBox(width: size(10)),
              Expanded(
                child: ElevatedButton(
                  onPressed: _canConfirm
                      ? () => Navigator.pop(
                          context,
                          DateTimeRange(start: startDate!, end: endDate!),
                        )
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: uiTheme.primary,
                    foregroundColor: selectedBtnTextColor,
                    disabledBackgroundColor: uiTheme.disabledColor.withValues(
                      alpha: 0.25,
                    ),
                    disabledForegroundColor: unselectedBtnTextColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(size(8)),
                    ),
                    padding: EdgeInsets.symmetric(vertical: sizeHeight(10)),
                  ),
                  child: Text(
                    'Pilih',
                    style: TextStyle(
                      fontSize: size(13),
                      fontWeight: FontWeight.w600,
                      color: _canConfirm
                          ? selectedBtnTextColor
                          : unselectedBtnTextColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PresetPill extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _PresetPill({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    return Material(
      color: uiTheme.background,
      borderRadius: BorderRadius.circular(AppRadius.circular),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.circular),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: size(10),
            vertical: sizeHeight(5),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.circular),
            border: Border.all(color: uiTheme.borderColor),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: uiTheme.onSurface,
              fontSize: size(11),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

