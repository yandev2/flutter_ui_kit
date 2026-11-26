import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/chart_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppPieChartDemoPage extends StatefulWidget {
  const AppPieChartDemoPage({super.key});

  @override
  State<AppPieChartDemoPage> createState() => _AppPieChartDemoPageState();
}

class _AppPieChartDemoPageState extends State<AppPieChartDemoPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppPieChart Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: pieChartDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Donut Chart + Center Summary',
            subtitle: 'Tap slice untuk pop-out & tap legend untuk toggle',
            doc: pieChartDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: AppPieChart(
              centerTitle: 'Total Omzet',
              centerValue: 'Rp 120 Jt',
              isLoading: _isLoading,
              slices: const [
                AppPieSlice(label: 'Produk A', value: 45),
                AppPieSlice(label: 'Produk B', value: 30),
                AppPieSlice(label: 'Produk C', value: 15),
                AppPieSlice(label: 'Lainnya', value: 10),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Pie Chart Penuh (innerRadiusRatio: 0)',
            doc: pieChartDoc,
            exampleIndex: 1,
          ),
          AppCard(
            child: AppPieChart(
              innerRadiusRatio: 0.0,
              isLoading: _isLoading,
              slices: const [
                AppPieSlice(label: 'Mobile', value: 62),
                AppPieSlice(label: 'Web', value: 26),
                AppPieSlice(label: 'Desktop', value: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

