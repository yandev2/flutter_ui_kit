import 'package:material_ui/material_ui.dart';
import 'package:heroicons/heroicons.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/input_and_selection_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppMonthPickerDemoPage extends StatefulWidget {
  const AppMonthPickerDemoPage({super.key});

  @override
  State<AppMonthPickerDemoPage> createState() => _AppMonthPickerDemoPageState();
}

class _AppMonthPickerDemoPageState extends State<AppMonthPickerDemoPage> {
  int? _selectedMonth1;
  int? _selectedMonth2;
  int? _selectedMonth3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppMonthPicker Demo',
          style: Theme.of(
            context,
          ).textTheme.titleLarge,
        ),
        actions: const [
          DemoCodeActionButton(doc: monthPickerDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          _buildSectionTitle('1. Basic Month Picker', 0),
          AppMonthPicker(
            hint: 'Pilih bulan',
            value: _selectedMonth1,
            onChanged: (val) => setState(() => _selectedMonth1 = val),
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('2. With Title & Prefix Icon', 0),
          AppMonthPicker(
            title: 'Bulan Kedatangan',
            hint: 'Pilih bulan',
            prefixIcon: HeroIcons.calendar,
            value: _selectedMonth2,
            onChanged: (val) => setState(() => _selectedMonth2 = val),
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('3. Loading State', 1),
          AppMonthPicker(
            title: 'Bulan Sinkronisasi',
            hint: 'Sedang memuat data...',
            isLoading: true,
            value: _selectedMonth3,
            onChanged: (val) => setState(() => _selectedMonth3 = val),
          ).paddingOnly(bottom: AppSpacing.xl),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, int exampleIndex) {
    return DemoSectionHeader(
      title: title,
      doc: monthPickerDoc,
      exampleIndex: exampleIndex,
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }
}
