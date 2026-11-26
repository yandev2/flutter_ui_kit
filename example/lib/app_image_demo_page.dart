import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppImageDemoPage extends StatelessWidget {
  const AppImageDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AppImage Demo', style: Theme.of(context).textTheme.titleLarge),
        actions: const [DemoCodeActionButton(doc: appImageDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Gambar Online & Border Radius',
            doc: appImageDoc,
            exampleIndex: 0,
          ),
          AppImage(
            imageUrl:
                'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
            width: double.infinity,
            height: sizeHeight(180),
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Error / Empty URL Fallback',
            doc: appImageDoc,
            exampleIndex: 1,
          ),
          Row(
            children: [
              AppImage(
                imageUrl: null,
                width: size(100),
                height: size(100),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              SizedBox(width: AppSpacing.md),
              AppImage(
                imageUrl: '',
                width: size(100),
                height: size(100),
                borderRadius: BorderRadius.circular(AppRadius.md),
                errorBackgroundColor:
                    context.uiTheme.primary.withValues(alpha: 0.1),
                errorIconColor: context.uiTheme.primary,
                errorIconSize: size(32),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

