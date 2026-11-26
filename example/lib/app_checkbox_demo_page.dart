import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppCheckboxDemoPage extends StatefulWidget {
  const AppCheckboxDemoPage({super.key});

  @override
  State<AppCheckboxDemoPage> createState() => _AppCheckboxDemoPageState();
}

class _AppCheckboxDemoPageState extends State<AppCheckboxDemoPage> {
  bool _solidChecked = true;
  bool _outlineChecked = false;
  bool? _tristateValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppCheckbox Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: checkboxDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Solid & Outline Variants',
            doc: checkboxDoc,
            exampleIndex: 0,
          ),
          AppCheckbox(
            value: _solidChecked,
            variant: AppCheckboxVariant.solid,
            title: 'Saya menyetujui syarat & ketentuan',
            description: 'Data Anda akan diproses secara aman.',
            onChanged: (val) => setState(() => _solidChecked = val ?? false),
          ),
          SizedBox(height: AppSpacing.md),
          AppCheckbox(
            value: _outlineChecked,
            variant: AppCheckboxVariant.outline,
            title: 'Kirim ringkasan mingguan',
            description: 'Ringkasan aktivitas dikirim setiap Senin pagi.',
            onChanged: (val) => setState(() => _outlineChecked = val ?? false),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Tristate & Disabled',
            doc: checkboxDoc,
            exampleIndex: 1,
          ),
          AppCheckbox(
            value: _tristateValue,
            tristate: true,
            title: 'Pilih Semua Item (Tristate)',
            description: 'Status saat ini: ${_tristateValue ?? 'sebagian (null)'}',
            onChanged: (val) => setState(() => _tristateValue = val),
          ),
          SizedBox(height: AppSpacing.md),
          const AppCheckbox(
            value: true,
            enabled: false,
            title: 'Opsi Terkunci (Disabled)',
            description: 'Checkbox tidak dapat diubah oleh pengguna.',
            onChanged: null,
          ),
        ],
      ),
    );
  }
}

