import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/chart_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppSparklineDemoPage extends StatefulWidget {
  const AppSparklineDemoPage({super.key});

  @override
  State<AppSparklineDemoPage> createState() => _AppSparklineDemoPageState();
}

class _AppSparklineDemoPageState extends State<AppSparklineDemoPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppSparkline Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: sparklineDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Line Sparkline (Auto Trend Color)',
            doc: sparklineDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Traffic Mingguan',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.uiTheme.hintColor,
                        ),
                      ),
                      SizedBox(height: sizeHeight(4)),
                      Text(
                        '+18.2%',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: context.uiTheme.success,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                AppSparkline(
                  width: size(120),
                  height: sizeHeight(44),
                  isLoading: _isLoading,
                  values: const [12, 16, 14, 22, 19, 28, 34],
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.md),
          AppCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bounce Rate',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.uiTheme.hintColor,
                        ),
                      ),
                      SizedBox(height: sizeHeight(4)),
                      Text(
                        '-9.4%',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: context.uiTheme.danger,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                AppSparkline(
                  width: size(120),
                  height: sizeHeight(44),
                  style: AppSparklineStyle.bar,
                  isLoading: _isLoading,
                  values: const [28, 25, 22, 24, 18, 15, 11],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

