import 'package:material_ui/material_ui.dart';
import 'package:heroicons/heroicons.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/input_and_selection_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppDatePickerDemoPage extends StatefulWidget {
  const AppDatePickerDemoPage({super.key});

  @override
  State<AppDatePickerDemoPage> createState() => _AppDatePickerDemoPageState();
}

class _AppDatePickerDemoPageState extends State<AppDatePickerDemoPage> {
  DateTime? _selectedDate1;
  DateTime? _selectedDate2;
  DateTime? _selectedDate3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppDatePicker Demo',
          style: Theme.of(
            context,
          ).textTheme.titleLarge,
        ),
        actions: const [
          DemoCodeActionButton(doc: datePickerDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          _buildSectionTitle('1. Basic Date Picker', 0),
          AppDatePicker(
            hint: 'Pilih tanggal',
            value: _selectedDate1,
            onChanged: (val) => setState(() => _selectedDate1 = val),
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('2. With Title & Prefix Icon', 0),
          AppDatePicker(
            title: 'Tanggal Lahir',
            hint: 'Pilih tanggal lahir Anda',
            prefixIcon: HeroIcons.calendarDays,
            value: _selectedDate2,
            onChanged: (val) => setState(() => _selectedDate2 = val),
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('3. Min/Max Date Range', 1),
          AppDatePicker(
            title: 'Tanggal Booking',
            hint: 'Pilih tanggal (7 hari ke depan)',
            minDate: DateTime.now(),
            maxDate: DateTime.now().add(const Duration(days: 7)),
            value: _selectedDate3,
            onChanged: (val) => setState(() => _selectedDate3 = val),
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('4. Read Only', 1),
          AppDatePicker(
            title: 'Tanggal Dibuat',
            value: DateTime(2024, 6, 15),
            readOnly: true,
            onChanged: (_) {},
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('5. Loading State', 1),
          AppDatePicker(
            title: 'Tanggal Keberangkatan',
            hint: 'Sedang memuat tanggal...',
            isLoading: true,
            onChanged: (val) {},
          ).paddingOnly(bottom: AppSpacing.xl),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, int exampleIndex) {
    return DemoSectionHeader(
      title: title,
      doc: datePickerDoc,
      exampleIndex: exampleIndex,
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }
}
