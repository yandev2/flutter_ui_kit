import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppSearchBarDemoPage extends StatefulWidget {
  const AppSearchBarDemoPage({super.key});

  @override
  State<AppSearchBarDemoPage> createState() => _AppSearchBarDemoPageState();
}

class _AppSearchBarDemoPageState extends State<AppSearchBarDemoPage> {
  String _debouncedQuery = '';
  bool _isSearching = false;
  final List<String> _items = const [
    'AppButton',
    'AppCard',
    'AppCheckbox',
    'AppDataTable',
    'AppDateRangePicker',
    'AppSearchBar',
    'AppBottomSheet',
    'AppAvatar',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _items
        .where((e) => e.toLowerCase().contains(_debouncedQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppSearchBar Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: searchBarDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Search Bar dengan Debounce',
            doc: searchBarDoc,
            exampleIndex: 0,
          ),
          AppSearchBar(
            hint: 'Cari komponen...',
            isLoading: _isSearching,
            onChanged: (_) => setState(() => _isSearching = true),
            onDebouncedChanged: (val) {
              setState(() {
                _debouncedQuery = val;
                _isSearching = false;
              });
            },
            onClear: () {
              setState(() {
                _debouncedQuery = '';
                _isSearching = false;
              });
            },
            trailingActions: [
              IconButton(
                tooltip: 'Filter',
                icon: HeroIcon(
                  HeroIcons.adjustmentsHorizontal,
                  size: size(20),
                  color: context.uiTheme.hintColor,
                ),
                onPressed: () =>
                    AppSnackbar.info(context, title: 'Filter diklik'),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          if (filtered.isEmpty)
            const AppEmptyState(
              title: 'Komponen tidak ditemukan',
              description: 'Coba kata kunci lain.',
              compact: true,
            )
          else
            ...filtered.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(child: Text(item)),
              ),
            ),
        ],
      ),
    );
  }
}

