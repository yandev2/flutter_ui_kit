import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';

Widget _wrapChart(Widget child) {
  return AppScaleInit(
    config: AppScaleConfig.adaptive(designSize: const Size(375, 812)),
    builder: (context, _) => MaterialApp(
      theme: AppTheme.lightThemeFor(context),
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('AppLineChart renders multi-series, legend toggle, and empty state',
      (tester) async {
    await tester.pumpWidget(
      _wrapChart(
        const AppLineChart(
          animateOnAppear: false,
          series: [
            AppLineSeries(
              name: 'Pemasukan',
              points: [
                AppChartPoint(label: 'Jan', value: 100),
                AppChartPoint(label: 'Feb', value: 200),
              ],
            ),
            AppLineSeries(
              name: 'Pengeluaran',
              points: [
                AppChartPoint(label: 'Jan', value: 50),
                AppChartPoint(label: 'Feb', value: 80),
              ],
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Pemasukan'), findsOneWidget);
    expect(find.text('Pengeluaran'), findsOneWidget);

    // Tap legend to toggle series visibility
    await tester.tap(find.text('Pengeluaran'));
    await tester.pump();

    // Tap chart area to show tooltip
    final chartPaint = find.descendant(
      of: find.byType(AppLineChart),
      matching: find.byType(CustomPaint),
    );
    await tester.tap(chartPaint);
    await tester.pump();
    expect(find.byType(AppChartTooltip), findsOneWidget);

    // Empty state
    await tester.pumpWidget(
      _wrapChart(const AppLineChart(series: [])),
    );
    expect(find.text('Data grafik kosong'), findsOneWidget);
  });

  testWidgets('AppBarChart renders grouped, stacked, and horizontal modes',
      (tester) async {
    const series = [
      AppBarSeries(
        name: 'Online',
        points: [
          AppChartPoint(label: 'Q1', value: 45),
          AppChartPoint(label: 'Q2', value: 60),
        ],
      ),
      AppBarSeries(
        name: 'Offline',
        points: [
          AppChartPoint(label: 'Q1', value: 30),
          AppChartPoint(label: 'Q2', value: 40),
        ],
      ),
    ];

    await tester.pumpWidget(
      _wrapChart(
        const Column(
          children: [
            AppBarChart(
              animateOnAppear: false,
              mode: AppBarChartMode.grouped,
              series: series,
            ),
            AppBarChart(
              animateOnAppear: false,
              mode: AppBarChartMode.stacked,
              direction: Axis.horizontal,
              series: series,
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Online'), findsNWidgets(2));
    expect(find.text('Offline'), findsNWidgets(2));

    // Loading skeleton state
    await tester.pumpWidget(
      _wrapChart(const AppBarChart(series: series, isLoading: true)),
    );
    expect(find.text('Online'), findsNothing);
  });

  testWidgets('AppPieChart renders donut center content and interactive legend',
      (tester) async {
    await tester.pumpWidget(
      _wrapChart(
        const AppPieChart(
          animateOnAppear: false,
          centerTitle: 'Total',
          centerValue: '100',
          slices: [
            AppPieSlice(label: 'A', value: 60),
            AppPieSlice(label: 'B', value: 40),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Total'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
    expect(find.text('A (60%)'), findsOneWidget);
    expect(find.text('B (40%)'), findsOneWidget);

    await tester.tap(find.text('A (60%)'));
    await tester.pump();
    expect(find.text('B (100%)'), findsOneWidget);
  });

  testWidgets('AppSparkline and AppGaugeChart render cleanly', (tester) async {
    await tester.pumpWidget(
      _wrapChart(
        const Column(
          children: [
            AppSparkline(
              animateOnAppear: false,
              values: [10, 14, 12, 18, 25],
            ),
            AppSparkline(
              animateOnAppear: false,
              style: AppSparklineStyle.bar,
              values: [20, 15, 10],
            ),
            AppGaugeChart(
              animateOnAppear: false,
              value: 78,
              label: 'Skor',
              formattedValue: '78%',
              subtitle: 'Baik',
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Skor'), findsOneWidget);
    expect(find.text('78%'), findsOneWidget);
    expect(find.text('Baik'), findsOneWidget);
  });
}

