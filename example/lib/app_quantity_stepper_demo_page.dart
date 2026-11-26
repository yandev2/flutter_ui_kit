import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppQuantityStepperDemoPage extends StatefulWidget {
  const AppQuantityStepperDemoPage({super.key});

  @override
  State<AppQuantityStepperDemoPage> createState() =>
      _AppQuantityStepperDemoPageState();
}

class _AppQuantityStepperDemoPageState
    extends State<AppQuantityStepperDemoPage> {
  int _qty1 = 1;
  int _qty2 = 2;
  int _qty3 = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppQuantityStepper Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: quantityStepperDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Stepper dengan Label Baris',
            doc: quantityStepperDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: AppQuantityStepper(
              title: 'Jumlah Tiket',
              description: 'Maksimal 5 tiket per transaksi',
              value: _qty1,
              min: 1,
              max: 5,
              onChanged: (val) => setState(() => _qty1 = val),
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Variasi Ukuran & Step',
            doc: quantityStepperDoc,
            exampleIndex: 0,
          ),
          Row(
            children: [
              AppQuantityStepper(
                value: _qty2,
                size: AppButtonSize.small,
                onChanged: (val) => setState(() => _qty2 = val),
              ),
              SizedBox(width: AppSpacing.md),
              AppQuantityStepper(
                value: _qty3,
                step: 5,
                max: 50,
                size: AppButtonSize.large,
                color: context.uiTheme.success,
                onChanged: (val) => setState(() => _qty3 = val),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

