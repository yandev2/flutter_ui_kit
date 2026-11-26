import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';

Widget _wrapApp(Widget child) {
  return AppScaleInit(
    config: AppScaleConfig.adaptive(designSize: const Size(375, 812)),
    builder: (context, _) => MaterialApp(
      theme: AppTheme.lightThemeFor(context),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('AppCheckbox toggles boolean and tristate values', (tester) async {
    bool? value = false;

    await tester.pumpWidget(
      _wrapApp(
        StatefulBuilder(
          builder: (context, setState) => AppCheckbox(
            value: value,
            tristate: true,
            title: 'Setuju',
            onChanged: (v) => setState(() => value = v),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Setuju'));
    await tester.pump();
    expect(value, isTrue);

    await tester.tap(find.text('Setuju'));
    await tester.pump();
    expect(value, isNull);

    await tester.tap(find.text('Setuju'));
    await tester.pump();
    expect(value, isFalse);
  });

  testWidgets('AppDivider renders optional label', (tester) async {
    await tester.pumpWidget(
      _wrapApp(const AppDivider(label: 'atau masuk dengan')),
    );

    expect(find.text('atau masuk dengan'), findsOneWidget);
  });

  testWidgets('AppCard and AppCard.stat render and handle tap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      _wrapApp(
        Column(
          children: [
            AppCard(
              onTap: () => tapped = true,
              child: const Text('Card Content'),
            ),
            AppCard.stat(
              title: 'Total',
              value: '120',
              trend: '+5%',
              isTrendPositive: true,
            ),
          ],
        ),
      ),
    );

    expect(find.text('Card Content'), findsOneWidget);
    expect(find.text('120'), findsOneWidget);
    await tester.tap(find.text('Card Content'));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets('AppBadge, AppCountBadge, and AppChip work properly',
      (tester) async {
    var chipSelected = false;
    await tester.pumpWidget(
      _wrapApp(
        StatefulBuilder(
          builder: (context, setState) => Column(
            children: [
              const AppBadge(label: 'Lunas', tone: AppBadgeTone.success),
              const AppCountBadge(count: 150, child: Icon(Icons.notifications)),
              AppChip(
                label: 'Flutter',
                selected: chipSelected,
                onSelected: (v) => setState(() => chipSelected = v),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Lunas'), findsOneWidget);
    expect(find.text('99+'), findsOneWidget);

    await tester.tap(find.text('Flutter'));
    await tester.pump();
    expect(chipSelected, isTrue);
  });

  testWidgets('AppAvatar extracts initials and AppAvatarGroup shows overflow',
      (tester) async {
    await tester.pumpWidget(
      _wrapApp(
        const Column(
          children: [
            AppAvatar(name: 'Ryan Pratama', showStatus: true, isOnline: true),
            AppAvatarGroup(
              maxVisible: 2,
              items: [
                AppAvatarItem(name: 'Ryan Pratama'),
                AppAvatarItem(name: 'Siti Aminah'),
                AppAvatarItem(name: 'Budi Santoso'),
              ],
            ),
          ],
        ),
      ),
    );

    expect(find.text('RP'), findsNWidgets(2));
    expect(find.text('SA'), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
  });

  testWidgets('AppBottomSheet.show opens and closes sheet', (tester) async {
    await tester.pumpWidget(
      _wrapApp(
        Builder(
          builder: (context) => AppButton(
            text: 'Open Sheet',
            onPressed: () {
              AppBottomSheet.show(
                context,
                title: 'Filter',
                child: const Text('Isi Sheet'),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Sheet'));
    await tester.pumpAndSettle();

    expect(find.text('Filter'), findsOneWidget);
    expect(find.text('Isi Sheet'), findsOneWidget);
  });

  testWidgets('AppEmptyState and AppErrorState trigger callbacks',
      (tester) async {
    var emptyAction = false;
    var retried = false;

    await tester.pumpWidget(
      _wrapApp(
        SingleChildScrollView(
          child: Column(
            children: [
              AppEmptyState(
                title: 'Kosong',
                actionText: 'Tambah',
                onAction: () => emptyAction = true,
              ),
              AppErrorState(
                description: 'Network error',
                onRetry: () => retried = true,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Tambah'));
    await tester.tap(find.text('Coba Lagi'));
    await tester.pump();

    expect(emptyAction, isTrue);
    expect(retried, isTrue);
  });

  testWidgets('AppAlert renders and handles dismissible', (tester) async {
    var dismissed = false;
    await tester.pumpWidget(
      _wrapApp(
        AppAlert(
          title: 'Peringatan',
          description: 'Cek ulang input.',
          variant: AppAlertVariant.warning,
          dismissible: true,
          onDismissed: () => dismissed = true,
        ),
      ),
    );

    expect(find.text('Peringatan'), findsOneWidget);
    await tester.tap(find.byType(GestureDetector).last);
    await tester.pump();
    expect(dismissed, isTrue);
  });

  testWidgets('AppAccordionGroup toggles exclusively when allowMultiple is false',
      (tester) async {
    await tester.pumpWidget(
      _wrapApp(
        const AppAccordionGroup(
          allowMultiple: false,
          initialExpandedIndex: 0,
          items: [
            AppAccordionItem(title: 'Q1', child: Text('Answer 1')),
            AppAccordionItem(title: 'Q2', child: Text('Answer 2')),
          ],
        ),
      ),
    );

    expect(find.text('Answer 1'), findsOneWidget);
    await tester.tap(find.text('Q2'));
    await tester.pumpAndSettle();

    expect(find.text('Answer 2'), findsOneWidget);
  });

  testWidgets('AppLoadingOverlay shows loading card when isLoading is true',
      (tester) async {
    await tester.pumpWidget(
      _wrapApp(
        const AppLoadingOverlay(
          isLoading: true,
          message: 'Memproses...',
          child: Text('Konten Utama'),
        ),
      ),
    );

    expect(find.text('Konten Utama'), findsOneWidget);
    expect(find.text('Memproses...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('AppSearchBar debounces and clears query', (tester) async {
    String debounced = '';
    var cleared = false;

    await tester.pumpWidget(
      _wrapApp(
        AppSearchBar(
          debounceDuration: const Duration(milliseconds: 200),
          onDebouncedChanged: (v) => debounced = v,
          onClear: () => cleared = true,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'flutter');
    await tester.pump(const Duration(milliseconds: 250));
    expect(debounced, 'flutter');

    await tester.tap(find.byType(GestureDetector).first);
    await tester.pump();
    expect(cleared, isTrue);
    expect(debounced, '');
  });

  testWidgets('AppQuantityStepper respects min and max bounds', (tester) async {
    var qty = 1;
    await tester.pumpWidget(
      _wrapApp(
        StatefulBuilder(
          builder: (context, setState) => AppQuantityStepper(
            value: qty,
            min: 1,
            max: 2,
            onChanged: (v) => setState(() => qty = v),
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.remove_rounded));
    await tester.pump();
    expect(qty, 1);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(qty, 2);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(qty, 2);
  });

  testWidgets('AppDateRangePicker opens popup and selects quick preset',
      (tester) async {
    DateTimeRange? picked;
    await tester.pumpWidget(
      _wrapApp(
        AppDateRangePicker(
          title: 'Periode',
          hint: 'Pilih rentang',
          onChanged: (r) => picked = r,
        ),
      ),
    );

    await tester.tap(find.text('Pilih rentang'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('7 Hari'));
    await tester.pump();
    await tester.tap(find.text('Pilih'));
    await tester.pumpAndSettle();

    expect(picked, isNotNull);
    expect(picked!.duration.inDays, 6);
  });

  testWidgets('AppDataTable renders rows, sorts, and selects', (tester) async {
    var sortedCol = -1;
    var sortAsc = true;
    final selected = <String>{};

    await tester.pumpWidget(
      _wrapApp(
        StatefulBuilder(
          builder: (context, setState) => AppDataTable<String>(
            columns: [
              AppTableColumn(
                label: 'Nama',
                sortable: true,
                cellBuilder: (_, row, _) => Text(row),
              ),
            ],
            rows: const ['Alpha', 'Beta'],
            selectable: true,
            isRowSelected: (r) => selected.contains(r),
            onRowSelectChanged: (r, s) {
              setState(() => s ? selected.add(r) : selected.remove(r));
            },
            onSort: (col, asc) {
              setState(() {
                sortedCol = col;
                sortAsc = asc;
              });
            },
          ),
        ),
      ),
    );

    expect(find.text('Alpha'), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);

    await tester.tap(find.text('Nama'));
    await tester.pump();
    expect(sortedCol, 0);
    expect(sortAsc, isTrue);

    await tester.tap(find.byType(AppCheckbox).at(1));
    await tester.pump();
    expect(selected.contains('Alpha'), isTrue);
  });

  testWidgets('AppDetailAppbar renders actions', (tester) async {
    await tester.pumpWidget(
      AppScaleInit(
        config: AppScaleConfig.adaptive(designSize: const Size(375, 812)),
        builder: (context, _) => MaterialApp(
          theme: AppTheme.lightThemeFor(context),
          home: Scaffold(
            body: CustomScrollView(
              slivers: [
                AppDetailAppbar(
                  title: 'Detail',
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.share),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.share), findsOneWidget);
  });
}

