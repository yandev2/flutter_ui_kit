import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppDateRangePickerDemoPage extends StatefulWidget {
  const AppDateRangePickerDemoPage({super.key});

  @override
  State<AppDateRangePickerDemoPage> createState() =>
      _AppDateRangePickerDemoPageState();
}

class _AppDateRangePickerDemoPageState
    extends State<AppDateRangePickerDemoPage> {
  DateTimeRange? _range1;
  DateTimeRange? _range2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppDateRangePicker Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: dateRangePickerDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Date Range Picker + Quick Presets',
            doc: dateRangePickerDoc,
            exampleIndex: 0,
          ),
          AppDateRangePicker(
            title: 'Periode Laporan',
            hint: 'Pilih rentang tanggal',
            prefixIcon: HeroIcons.calendarDays,
            value: _range1,
            onChanged: (val) => setState(() => _range1 = val),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Dengan Batas Min/Max (Tanpa Preset)',
            doc: dateRangePickerDoc,
            exampleIndex: 0,
          ),
          AppDateRangePicker(
            title: 'Jadwal Cuti',
            hint: 'Maksimal 30 hari ke depan',
            showQuickPresets: false,
            minDate: DateTime.now(),
            maxDate: DateTime.now().add(const Duration(days: 30)),
            value: _range2,
            onChanged: (val) => setState(() => _range2 = val),
          ),
        ],
      ),
    );
  }
}

