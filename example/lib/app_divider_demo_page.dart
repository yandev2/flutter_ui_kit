import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppDividerDemoPage extends StatelessWidget {
  const AppDividerDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppDivider Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: dividerDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Solid Divider',
            doc: dividerDoc,
            exampleIndex: 0,
          ),
          const AppDivider(),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Dashed Divider',
            doc: dividerDoc,
            exampleIndex: 0,
          ),
          AppDivider(
            variant: AppDividerVariant.dashed,
            dashWidth: size(8),
            dashSpace: size(5),
            color: context.uiTheme.primary.withValues(alpha: 0.5),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '3. Labeled Dividers',
            doc: dividerDoc,
            exampleIndex: 0,
          ),
          const AppDivider(
            label: 'atau masuk dengan',
            labelPosition: AppDividerLabelPosition.center,
          ),
          SizedBox(height: AppSpacing.lg),
          const AppDivider(
            label: 'Informasi Tambahan',
            labelPosition: AppDividerLabelPosition.start,
          ),
          SizedBox(height: AppSpacing.lg),
          const AppDivider(
            label: 'Akhir Bagian',
            labelPosition: AppDividerLabelPosition.end,
            variant: AppDividerVariant.dashed,
          ),
        ],
      ),
    );
  }
}

