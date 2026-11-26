import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppCardDemoPage extends StatefulWidget {
  const AppCardDemoPage({super.key});

  @override
  State<AppCardDemoPage> createState() => _AppCardDemoPageState();
}

class _AppCardDemoPageState extends State<AppCardDemoPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AppCard Demo', style: Theme.of(context).textTheme.titleLarge),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _isLoading = !_isLoading),
          ),
          const DemoCodeActionButton(doc: cardDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Card Variants',
            doc: cardDoc,
            exampleIndex: 0,
          ),
          AppCard(
            variant: AppCardVariant.outlined,
            isLoading: _isLoading,
            onTap: () => AppSnackbar.info(context, title: 'Outlined Card tapped'),
            child: const Text('Outlined Card (default, mendukung onTap ripple)'),
          ),
          SizedBox(height: AppSpacing.md),
          AppCard(
            variant: AppCardVariant.elevated,
            isLoading: _isLoading,
            child: const Text('Elevated Card dengan bayangan lembut'),
          ),
          SizedBox(height: AppSpacing.md),
          AppCard(
            variant: AppCardVariant.filled,
            isLoading: _isLoading,
            child: const Text('Filled Card untuk section bertingkat'),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Stat / KPI Cards',
            doc: cardDoc,
            exampleIndex: 1,
          ),
          Row(
            children: [
              Expanded(
                child: AppCard.stat(
                  title: 'Pendapatan',
                  value: 'Rp 48,5 Jt',
                  trend: '+12.4%',
                  isTrendPositive: true,
                  subtitle: 'bulan ini',
                  icon: HeroIcons.banknotes,
                  isLoading: _isLoading,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppCard.stat(
                  title: 'Komplain',
                  value: '14',
                  trend: '-3.1%',
                  isTrendPositive: false,
                  subtitle: 'minggu ini',
                  icon: HeroIcons.exclamationCircle,
                  accentColor: context.uiTheme.warning,
                  isLoading: _isLoading,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

