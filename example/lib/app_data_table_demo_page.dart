import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class _UserRow {
  final int id;
  final String name;
  final String role;
  final bool active;
  final int orders;

  const _UserRow({
    required this.id,
    required this.name,
    required this.role,
    required this.active,
    required this.orders,
  });
}

class AppDataTableDemoPage extends StatefulWidget {
  const AppDataTableDemoPage({super.key});

  @override
  State<AppDataTableDemoPage> createState() => _AppDataTableDemoPageState();
}

class _AppDataTableDemoPageState extends State<AppDataTableDemoPage> {
  final List<_UserRow> _users = [
    const _UserRow(
      id: 1,
      name: 'Ryan Pratama',
      role: 'Admin',
      active: true,
      orders: 42,
    ),
    const _UserRow(
      id: 2,
      name: 'Siti Aminah',
      role: 'Editor',
      active: true,
      orders: 28,
    ),
    const _UserRow(
      id: 3,
      name: 'Budi Santoso',
      role: 'Viewer',
      active: false,
      orders: 9,
    ),
    const _UserRow(
      id: 4,
      name: 'Dewi Lestari',
      role: 'Manager',
      active: true,
      orders: 64,
    ),
  ];

  final Set<int> _selectedIds = {1};
  int? _sortIndex = 0;
  bool _sortAscending = true;
  bool _isLoading = false;

  void _handleSort(int colIndex, bool ascending) {
    setState(() {
      _sortIndex = colIndex;
      _sortAscending = ascending;
      _users.sort((a, b) {
        int cmp;
        if (colIndex == 0) {
          cmp = a.name.compareTo(b.name);
        } else if (colIndex == 3) {
          cmp = a.orders.compareTo(b.orders);
        } else {
          cmp = 0;
        }
        return ascending ? cmp : -cmp;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppDataTable Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: dataTableDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.md),
        children: [
          const DemoSectionHeader(
            title: '1. Tabel Data Interaktif (Sort + Select + Striped)',
            doc: dataTableDoc,
            exampleIndex: 0,
          ),
          AppDataTable<_UserRow>(
            columns: [
              AppTableColumn(
                label: 'Pengguna',
                width: 170,
                sortable: true,
                cellBuilder: (context, row, _) => Row(
                  children: [
                    AppAvatar(name: row.name, radius: size(14)),
                    SizedBox(width: size(8)),
                    Expanded(
                      child: Text(
                        row.name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              AppTableColumn(
                label: 'Role',
                width: 100,
                cellBuilder: (_, row, _) => Text(row.role),
              ),
              AppTableColumn(
                label: 'Status',
                width: 110,
                cellBuilder: (_, row, _) => AppBadge(
                  label: row.active ? 'Aktif' : 'Nonaktif',
                  tone: row.active
                      ? AppBadgeTone.success
                      : AppBadgeTone.neutral,
                  size: AppBadgeSize.small,
                ),
              ),
              AppTableColumn(
                label: 'Orders',
                width: 90,
                alignment: Alignment.centerRight,
                sortable: true,
                cellBuilder: (_, row, _) => Text('${row.orders}'),
              ),
            ],
            rows: _users,
            minTableWidth: 520,
            striped: true,
            selectable: true,
            isLoading: _isLoading,
            isRowSelected: (row) => _selectedIds.contains(row.id),
            onRowSelectChanged: (row, selected) {
              setState(() {
                selected
                    ? _selectedIds.add(row.id)
                    : _selectedIds.remove(row.id);
              });
            },
            onSelectAllChanged: (selectAll) {
              setState(() {
                _selectedIds.clear();
                if (selectAll) {
                  _selectedIds.addAll(_users.map((u) => u.id));
                }
              });
            },
            sortColumnIndex: _sortIndex,
            sortAscending: _sortAscending,
            onSort: _handleSort,
            onRowTap: (row) =>
                AppSnackbar.info(context, title: 'Dipilih: ${row.name}'),
          ),
        ],
      ),
    );
  }
}

