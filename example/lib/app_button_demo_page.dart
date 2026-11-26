import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/feedback_and_navigation_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppButtonDemoPage extends StatelessWidget {
  const AppButtonDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppButton Demo',
          style: Theme.of(
            context,
          ).textTheme.titleLarge,
        ),
        actions: const [
          DemoCodeActionButton(doc: buttonDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          _buildSectionTitle('1. Variants', 0),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                text: 'Solid',
                onPressed: () {},
                variant: AppButtonVariant.solid,
              ),
              AppButton(
                text: 'Outline',
                onPressed: () {},
                variant: AppButtonVariant.outline,
              ),
              AppButton(
                text: 'Dashed',
                onPressed: () {},
                variant: AppButtonVariant.dashed,
              ),
              AppButton(
                text: 'Smooth',
                onPressed: () {},
                variant: AppButtonVariant.smooth,
              ),
              AppButton(
                text: 'Gradient',
                onPressed: () {},
                variant: AppButtonVariant.gradient,
              ),
              AppButton(
                text: 'Raised',
                onPressed: () {},
                variant: AppButtonVariant.raised,
              ),
              AppButton(
                text: 'Text',
                onPressed: () {},
                variant: AppButtonVariant.text,
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('2. Shapes', 1),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                text: 'Rounded',
                onPressed: () {},
                shape: AppButtonShape.rounded,
              ),
              AppButton(
                text: 'Pill',
                onPressed: () {},
                shape: AppButtonShape.pill,
              ),
              AppButton(
                text: 'Sq',
                onPressed: () {},
                shape: AppButtonShape.square,
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('3. Sizes', 1),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              AppButton(
                text: 'Small',
                onPressed: () {},
                size: AppButtonSize.small,
              ),
              AppButton(
                text: 'Medium',
                onPressed: () {},
                size: AppButtonSize.medium,
              ),
              AppButton(
                text: 'Large',
                onPressed: () {},
                size: AppButtonSize.large,
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('4. Icon Placement', 2),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                text: 'Left Icon',
                icon: Icons.favorite,
                iconPosition: IconPosition.left,
                onPressed: () {},
              ),
              AppButton(
                text: 'Right Icon',
                icon: Icons.arrow_forward,
                iconPosition: IconPosition.right,
                onPressed: () {},
              ),
              AppButton(
                text: 'Top Icon',
                icon: Icons.cloud_upload,
                iconPosition: IconPosition.top,
                onPressed: () {},
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('5. Icon-Only Buttons', 2),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton.icon(icon: Icons.add, onPressed: () {}),
              AppButton.icon(
                icon: Icons.delete,
                shape: AppButtonShape.square,
                variant: AppButtonVariant.outline,
                color: context.uiTheme.danger,
                onPressed: () {},
              ),
              AppButton.icon(
                icon: Icons.notifications,
                variant: AppButtonVariant.smooth,
                color: context.uiTheme.warning,
                onPressed: () {},
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('6. Loading State', 3),
          AppButton(
            text: 'Submit Data',
            isLoading: true,
            isMax: true,
            onPressed: () {},
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('7. Custom Colors', 3),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                text: 'Success',
                color: context.uiTheme.success,
                onPressed: () {},
              ),
              AppButton(
                text: 'Danger Outline',
                color: context.uiTheme.danger,
                variant: AppButtonVariant.outline,
                onPressed: () {},
              ),
              AppButton(
                text: 'Custom Gradient',
                gradientColors: const [Colors.orange, Colors.deepOrange],
                onPressed: () {},
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('8. Custom Text Style', 3),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton(
                text: 'Letter Spacing',
                textStyle: const TextStyle(
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
                onPressed: () {},
              ),
              AppButton(
                text: 'Italic Label',
                variant: AppButtonVariant.outline,
                textStyle: const TextStyle(
                  fontStyle: FontStyle.italic,
                ),
                onPressed: () {},
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),

          _buildSectionTitle('9. isMax Full Width', 3),
          AppButton(
            text: 'Full Width in Column',
            isMax: true,
            onPressed: () {},
          ).paddingOnly(bottom: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: 'isMax in Expanded',
                  isMax: true,
                  onPressed: () {},
                ),
              ),
            ],
          ).paddingOnly(bottom: AppSpacing.xl),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, int exampleIndex) {
    return DemoSectionHeader(
      title: title,
      doc: buttonDoc,
      exampleIndex: exampleIndex,
      titleStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }
}
