import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/theme.dart';
import 'app_checkbox.dart';
import 'app_state_view.dart';

/// Definisi kolom untuk [AppDataTable].
class AppTableColumn<T> {
  final String label;
  final double? width;
  final int flex;
  final AlignmentGeometry alignment;
  final bool sortable;
  final Widget Function(BuildContext context, T row, int index) cellBuilder;

  const AppTableColumn({
    required this.label,
    required this.cellBuilder,
    this.width,
    this.flex = 1,
    this.alignment = Alignment.centerLeft,
    this.sortable = false,
  });
}

/// Komponen tabel data responsif bertema [UIComponentTheme] dengan dukungan
/// sorting, seleksi baris ([AppCheckbox]), sticky header, horizontal scroll,
/// baris belang (*striped*), state kosong, dan skeleton loading.
class AppDataTable<T> extends StatelessWidget {
  final List<AppTableColumn<T>> columns;
  final List<T> rows;
  final int? sortColumnIndex;
  final bool sortAscending;
  final void Function(int columnIndex, bool ascending)? onSort;

  final bool selectable;
  final bool Function(T row)? isRowSelected;
  final void Function(T row, bool selected)? onRowSelectChanged;
  final void Function(bool selectAll)? onSelectAllChanged;
  final ValueChanged<T>? onRowTap;

  final bool isLoading;
  final int loadingRowCount;
  final Widget? emptyWidget;
  final String emptyTitle;
  final String? emptyDescription;

  final bool striped;
  final bool showRowDividers;
  final double? maxHeight;
  final double? minTableWidth;
  final double? rowHeight;
  final Color? headerColor;
  final double? borderRadius;

  const AppDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.sortColumnIndex,
    this.sortAscending = true,
    this.onSort,
    this.selectable = false,
    this.isRowSelected,
    this.onRowSelectChanged,
    this.onSelectAllChanged,
    this.onRowTap,
    this.isLoading = false,
    this.loadingRowCount = 5,
    this.emptyWidget,
    this.emptyTitle = 'Belum ada data',
    this.emptyDescription,
    this.striped = false,
    this.showRowDividers = true,
    this.maxHeight,
    this.minTableWidth,
    this.rowHeight,
    this.headerColor,
    this.borderRadius,
  });

  Widget _wrapColumnCell({
    required AppTableColumn<T> column,
    required Widget child,
  }) {
    if (column.width != null) {
      return SizedBox(
        width: column.width,
        child: Align(alignment: column.alignment, child: child),
      );
    }
    return Expanded(
      flex: column.flex,
      child: Align(alignment: column.alignment, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final radius = borderRadius ?? size(12);
    final resolvedRowHeight = rowHeight ?? sizeHeight(50);

    final allSelected =
        rows.isNotEmpty &&
        isRowSelected != null &&
        rows.every((r) => isRowSelected!(r));
    final someSelected =
        rows.isNotEmpty &&
        isRowSelected != null &&
        rows.any((r) => isRowSelected!(r));
    final bool? headerCheckValue = allSelected
        ? true
        : (someSelected ? null : false);

    final header = Container(
      constraints: BoxConstraints(minHeight: sizeHeight(44)),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: sizeHeight(10),
      ),
      decoration: BoxDecoration(
        color: headerColor ?? uiTheme.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
        border: Border(bottom: BorderSide(color: uiTheme.borderColor)),
      ),
      child: Row(
        children: [
          if (selectable)
            Padding(
              padding: EdgeInsets.only(right: size(12)),
              child: AppCheckbox(
                value: headerCheckValue,
                tristate: true,
                onChanged: onSelectAllChanged != null
                    ? (val) => onSelectAllChanged!(val ?? false)
                    : null,
              ),
            ),
          for (var i = 0; i < columns.length; i++)
            _wrapColumnCell(
              column: columns[i],
              child: _HeaderCell(
                label: columns[i].label,
                sortable: columns[i].sortable && onSort != null,
                isSorted: sortColumnIndex == i,
                ascending: sortAscending,
                onTap: columns[i].sortable && onSort != null
                    ? () {
                        final nextAsc = sortColumnIndex == i
                            ? !sortAscending
                            : true;
                        onSort!(i, nextAsc);
                      }
                    : null,
              ),
            ),
        ],
      ),
    );

    Widget body;
    if (isLoading) {
      body = Skeletonizer(
        enabled: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(loadingRowCount, (rowIndex) {
            return Container(
              constraints: BoxConstraints(minHeight: resolvedRowHeight),
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: sizeHeight(10),
              ),
              decoration: BoxDecoration(
                border: showRowDividers && rowIndex < loadingRowCount - 1
                    ? Border(
                        bottom: BorderSide(
                          color: uiTheme.borderColor.withValues(alpha: 0.6),
                        ),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  if (selectable)
                    Padding(
                      padding: EdgeInsets.only(right: size(12)),
                      child: const Bone.square(size: 20),
                    ),
                  for (var col in columns)
                    _wrapColumnCell(
                      column: col,
                      child: Text(
                        'Placeholder',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                ],
              ),
            );
          }),
        ),
      );
    } else if (rows.isEmpty) {
      body = emptyWidget ??
          AppEmptyState(
            title: emptyTitle,
            description: emptyDescription,
            compact: true,
          );
    } else {
      final rowsWidget = Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(rows.length, (rowIndex) {
          final row = rows[rowIndex];
          final selected = isRowSelected?.call(row) ?? false;
          final rowBg = selected
              ? uiTheme.primary.withValues(alpha: 0.06)
              : (striped && rowIndex.isOdd
                    ? uiTheme.background.withValues(alpha: 0.5)
                    : Colors.transparent);

          return Material(
            color: rowBg,
            child: InkWell(
              onTap: onRowTap != null ? () => onRowTap!(row) : null,
              child: Container(
                constraints: BoxConstraints(minHeight: resolvedRowHeight),
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: sizeHeight(10),
                ),
                decoration: BoxDecoration(
                  border: showRowDividers && rowIndex < rows.length - 1
                      ? Border(
                          bottom: BorderSide(
                            color: uiTheme.borderColor.withValues(alpha: 0.7),
                          ),
                        )
                      : null,
                ),
                child: Row(
                  children: [
                    if (selectable)
                      Padding(
                        padding: EdgeInsets.only(right: size(12)),
                        child: AppCheckbox(
                          value: selected,
                          onChanged: onRowSelectChanged != null
                              ? (val) => onRowSelectChanged!(row, val ?? false)
                              : null,
                        ),
                      ),
                    for (var col in columns)
                      _wrapColumnCell(
                        column: col,
                        child: col.cellBuilder(context, row, rowIndex),
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      );

      if (maxHeight != null) {
        body = ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight!),
          child: SingleChildScrollView(child: rowsWidget),
        );
      } else {
        body = rowsWidget;
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: uiTheme.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: uiTheme.borderColor),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final effectiveWidth = minTableWidth != null &&
                    constraints.maxWidth < minTableWidth!
                ? minTableWidth!
                : constraints.maxWidth;
            final tableContent = SizedBox(
              width: effectiveWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [header, body],
              ),
            );

            if (effectiveWidth > constraints.maxWidth) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: tableContent,
              );
            }
            return tableContent;
          },
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final bool sortable;
  final bool isSorted;
  final bool ascending;
  final VoidCallback? onTap;

  const _HeaderCell({
    required this.label,
    required this.sortable,
    required this.isSorted,
    required this.ascending,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isSorted ? uiTheme.primary : uiTheme.onSurface,
              fontSize: size(12),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (sortable) ...[
          SizedBox(width: size(4)),
          Icon(
            isSorted
                ? (ascending
                      ? Icons.arrow_upward_rounded
                      : Icons.arrow_downward_rounded)
                : Icons.unfold_more_rounded,
            size: size(15),
            color: isSorted ? uiTheme.primary : uiTheme.hintColor,
          ),
        ],
      ],
    );

    if (!sortable || onTap == null) return content;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: content,
    );
  }
}

