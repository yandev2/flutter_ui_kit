import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/chart_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppGaugeChartDemoPage extends StatefulWidget {
  const AppGaugeChartDemoPage({super.key});

  @override
  State<AppGaugeChartDemoPage> createState() => _AppGaugeChartDemoPageState();
}

class _AppGaugeChartDemoPageState extends State<AppGaugeChartDemoPage> {
  double _score = 78;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppGaugeChart Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: gaugeChartDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Gradient Gauge + Simulasi',
            doc: gaugeChartDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: Column(
              children: [
                AppGaugeChart(
                  value: _score,
                  label: 'Skor Performa',
                  formattedValue: '${_score.round()}%',
                  subtitle: _score >= 75 ? 'Sangat Baik' : 'Perlu Ditingkatkan',
                  isLoading: _isLoading,
                  gradientColors: [
                    context.uiTheme.warning,
                    context.uiTheme.success,
                  ],
                ),
                SizedBox(height: AppSpacing.md),
                Slider(
                  value: _score,
                  min: 0,
                  max: 100,
                  onChanged: (v) => setState(() => _score = v),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Segmented Zone Gauge',
            doc: gaugeChartDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: AppGaugeChart(
              value: 64,
              label: 'Kuota Storage',
              formattedValue: '64 GB',
              subtitle: 'dari 100 GB',
              isLoading: _isLoading,
              color: context.uiTheme.warning,
              segments: [
                AppGaugeSegment(ratio: 50, color: context.uiTheme.success),
                AppGaugeSegment(ratio: 30, color: context.uiTheme.warning),
                AppGaugeSegment(ratio: 20, color: context.uiTheme.danger),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

