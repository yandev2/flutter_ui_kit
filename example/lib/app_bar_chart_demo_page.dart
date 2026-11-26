import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/chart_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppBarChartDemoPage extends StatefulWidget {
  const AppBarChartDemoPage({super.key});

  @override
  State<AppBarChartDemoPage> createState() => _AppBarChartDemoPageState();
}

class _AppBarChartDemoPageState extends State<AppBarChartDemoPage> {
  bool _isLoading = false;
  AppBarChartMode _mode = AppBarChartMode.grouped;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppBarChart Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: barChartDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Grouped & Stacked Bar Chart',
            doc: barChartDoc,
            exampleIndex: 0,
          ),
          AppSegmentedSwitch<AppBarChartMode>(
            options: const {
              AppBarChartMode.grouped: 'Grouped',
              AppBarChartMode.stacked: 'Stacked',
              AppBarChartMode.single: 'Single',
            },
            selectedValue: _mode,
            onChanged: (v) => setState(() => _mode = v),
            height: 36,
          ),
          SizedBox(height: AppSpacing.md),
          AppCard(
            child: AppBarChart(
              mode: _mode,
              isLoading: _isLoading,
              series: [
                AppBarSeries(
                  name: 'Online',
                  color: context.uiTheme.primary,
                  points: const [
                    AppChartPoint(label: 'Q1', value: 45),
                    AppChartPoint(label: 'Q2', value: 62),
                    AppChartPoint(label: 'Q3', value: 58),
                    AppChartPoint(label: 'Q4', value: 84),
                  ],
                ),
                AppBarSeries(
                  name: 'Offline',
                  color: context.uiTheme.success,
                  points: const [
                    AppChartPoint(label: 'Q1', value: 30),
                    AppChartPoint(label: 'Q2', value: 40),
                    AppChartPoint(label: 'Q3', value: 35),
                    AppChartPoint(label: 'Q4', value: 52),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Horizontal Bar Chart (Gradient)',
            doc: barChartDoc,
            exampleIndex: 1,
          ),
          AppCard(
            child: AppBarChart(
              mode: AppBarChartMode.single,
              direction: Axis.horizontal,
              showValues: true,
              isLoading: _isLoading,
              series: [
                AppBarSeries(
                  name: 'Penjualan',
                  gradientColors: [
                    context.uiTheme.primary,
                    context.uiTheme.info,
                  ],
                  points: const [
                    AppChartPoint(label: 'Elektronik', value: 840),
                    AppChartPoint(label: 'Fashion', value: 620),
                    AppChartPoint(label: 'Makanan', value: 510),
                    AppChartPoint(label: 'Kesehatan', value: 390),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

