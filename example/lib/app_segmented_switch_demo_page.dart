import 'package:material_ui/material_ui.dart';
import 'package:heroicons/heroicons.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'package:ui_component_flutter/theme/app_scale.dart' as scale;
import 'docs/feedback_and_navigation_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppSegmentedSwitchDemoPage extends StatefulWidget {
  const AppSegmentedSwitchDemoPage({super.key});

  @override
  State<AppSegmentedSwitchDemoPage> createState() =>
      _AppSegmentedSwitchDemoPageState();
}

class _AppSegmentedSwitchDemoPageState
    extends State<AppSegmentedSwitchDemoPage> {
  // Demo 1: T = String
  String _selectedString = 'Option 1';

  // Demo 2: T = bool
  bool _selectedBool = true;

  // Demo 3: T = int
  int _selectedInt = 1;

  // Demo 4: T = String (compact height)
  String _selectedCompact = 'A';

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppSegmentedSwitch Demo',
          style: Theme.of(
            context,
          ).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(_isLoading ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() {
                _isLoading = !_isLoading;
              });
            },
          ),
          const DemoCodeActionButton(doc: segmentedSwitchDoc),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(scale.size(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // DEMO 1: String type
            // ==========================================
            DemoSectionHeader(
              title: '1. String Values (Default Styling)',
              doc: segmentedSwitchDoc,
              exampleIndex: 0,
              titleStyle: TextStyle(
                fontSize: scale.size(16),
                fontWeight: FontWeight.bold,
                color: context.uiTheme.onSurface,
              ),
              padding: EdgeInsets.only(bottom: scale.sizeHeight(16)),
            ),
            AppSegmentedSwitch<String>(
              options: {
                'Option 1': 'Daily',
                'Option 2': 'Weekly',
                'Option 3': 'Monthly',
              },
              icons: {
                'Option 1': HeroIcons.calendar,
                'Option 2': HeroIcons.calendarDays,
                'Option 3': HeroIcons.calendarDateRange,
              },
              selectedValue: _selectedString,
              isLoading: _isLoading,
              onChanged: (val) {
                setState(() => _selectedString = val);
              },
            ),
            SizedBox(height: scale.sizeHeight(16)),
            Text(
              'Selected Value: $_selectedString',
              style: TextStyle(color: context.uiTheme.primary),
            ),
            SizedBox(height: scale.sizeHeight(32)),

            // ==========================================
            // DEMO 2: Boolean type
            // ==========================================
            DemoSectionHeader(
              title: '2. Boolean Values (Custom Styling)',
              doc: segmentedSwitchDoc,
              exampleIndex: 1,
              titleStyle: TextStyle(
                fontSize: scale.size(16),
                fontWeight: FontWeight.bold,
                color: context.uiTheme.onSurface,
              ),
              padding: EdgeInsets.only(bottom: scale.sizeHeight(16)),
            ),
            AppSegmentedSwitch<bool>(
              options: {true: 'Yes, I agree', false: 'No, thanks'},
              selectedValue: _selectedBool,
              onChanged: (val) {
                setState(() => _selectedBool = val);
              },
              activeColor: context.uiTheme.success,
              inactiveColor: context.uiTheme.disabledColor,
              backgroundColor: context.uiTheme.surface,
              borderRadius: BorderRadius.circular(scale.size(8)),
              isLoading: _isLoading,
            ),
            SizedBox(height: scale.sizeHeight(16)),
            Text(
              'Selected Value: $_selectedBool',
              style: TextStyle(color: context.uiTheme.success),
            ),
            SizedBox(height: scale.sizeHeight(32)),

            // ==========================================
            // DEMO 3: Integer type
            // ==========================================
            DemoSectionHeader(
              title: '3. Integer Values (Custom Size & Padding)',
              doc: segmentedSwitchDoc,
              exampleIndex: 1,
              titleStyle: TextStyle(
                fontSize: scale.size(16),
                fontWeight: FontWeight.bold,
                color: context.uiTheme.onSurface,
              ),
              padding: EdgeInsets.only(bottom: scale.sizeHeight(16)),
            ),
            AppSegmentedSwitch<int>(
              options: {1: 'One', 2: 'Two', 3: 'Three', 4: 'Four'},
              selectedValue: _selectedInt,
              onChanged: (val) {
                setState(() => _selectedInt = val);
              },
              activeColor: context.uiTheme.error,
              borderRadius: BorderRadius.circular(scale.size(24)),
              textSize: scale.size(12),
              padding: EdgeInsets.all(scale.size(6)),
              isLoading: _isLoading,
            ),
            SizedBox(height: scale.sizeHeight(16)),
            Text(
              'Selected Value: $_selectedInt',
              style: TextStyle(color: context.uiTheme.error),
            ),
            SizedBox(height: scale.sizeHeight(32)),

            // ==========================================
            // DEMO 4: Custom height
            // ==========================================
            DemoSectionHeader(
              title: '4. Custom Height',
              doc: segmentedSwitchDoc,
              exampleIndex: 1,
              titleStyle: TextStyle(
                fontSize: scale.size(16),
                fontWeight: FontWeight.bold,
                color: context.uiTheme.onSurface,
              ),
              padding: EdgeInsets.only(bottom: scale.sizeHeight(16)),
            ),
            AppSegmentedSwitch<String>(
              options: {'A': 'Tab A', 'B': 'Tab B', 'C': 'Tab C'},
              selectedValue: _selectedCompact,
              onChanged: (val) {
                setState(() => _selectedCompact = val);
              },
              height: 32,
              textSize: scale.size(12),
              padding: EdgeInsets.all(scale.size(2)),
              isLoading: _isLoading,
            ),
            SizedBox(height: scale.sizeHeight(16)),
            Text(
              'Selected Value: $_selectedCompact',
              style: TextStyle(color: context.uiTheme.primary),
            ),
          ],
        ),
      ),
    );
  }
}
