import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/chart_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppLineChartDemoPage extends StatefulWidget {
  const AppLineChartDemoPage({super.key});

  @override
  State<AppLineChartDemoPage> createState() => _AppLineChartDemoPageState();
}

class _AppLineChartDemoPageState extends State<AppLineChartDemoPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppLineChart Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: lineChartDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Multi-Series, Area Gradient & Dashed Target',
            subtitle: 'Tap / geser / arahkan kursor untuk melihat tooltip nilai',
            doc: lineChartDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: AppLineChart(
              isLoading: _isLoading,
              valueFormatter: (v) => v.toRupiah(compact: true),
              series: [
                const AppLineSeries(
                  name: 'Pemasukan',
                  points: [
                    AppChartPoint(label: 'Jan', value: 12000000),
                    AppChartPoint(label: 'Feb', value: 15500000),
                    AppChartPoint(label: 'Mar', value: 14000000),
                    AppChartPoint(label: 'Apr', value: 21000000),
                    AppChartPoint(label: 'Mei', value: 24500000),
                  ],
                ),
                AppLineSeries(
                  name: 'Pengeluaran',
                  color: context.uiTheme.warning,
                  showArea: false,
                  dashed: true,
                  points: const [
                    AppChartPoint(label: 'Jan', value: 8000000),
                    AppChartPoint(label: 'Feb', value: 9200000),
                    AppChartPoint(label: 'Mar', value: 10500000),
                    AppChartPoint(label: 'Apr', value: 11200000),
                    AppChartPoint(label: 'Mei', value: 12800000),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Garis Lurus Tanpa Area',
            doc: lineChartDoc,
            exampleIndex: 1,
          ),
          AppCard(
            child: AppLineChart(
              height: sizeHeight(190),
              isLoading: _isLoading,
              series: [
                AppLineSeries(
                  name: 'Pengunjung',
                  curved: false,
                  showArea: false,
                  color: context.uiTheme.info,
                  points: const [
                    AppChartPoint(label: 'Sen', value: 120),
                    AppChartPoint(label: 'Sel', value: 185),
                    AppChartPoint(label: 'Rab', value: 160),
                    AppChartPoint(label: 'Kam', value: 240),
                    AppChartPoint(label: 'Jum', value: 210),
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

