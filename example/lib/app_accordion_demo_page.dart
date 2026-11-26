import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppAccordionDemoPage extends StatelessWidget {
  const AppAccordionDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppAccordion Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: accordionDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Single Accordion',
            doc: accordionDoc,
            exampleIndex: 0,
          ),
          const AppAccordion(
            title: 'Rincian Biaya Admin',
            subtitle: 'Total biaya Rp 2.500',
            leadingIcon: HeroIcons.receiptPercent,
            initiallyExpanded: true,
            child: Text(
              'Biaya layanan platform Rp 2.250 dan PPN 11% Rp 250 sudah termasuk dalam total pembayaran.',
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Accordion Group (FAQ Exclusive)',
            doc: accordionDoc,
            exampleIndex: 1,
          ),
          const AppAccordionGroup(
            allowMultiple: false,
            initialExpandedIndex: 0,
            items: [
              AppAccordionItem(
                title: 'Bagaimana cara mengubah tema?',
                child: Text(
                  'Override UIComponentTheme melalui AppTheme.lightThemeFor(context).copyWith(extensions: [...]).',
                ),
              ),
              AppAccordionItem(
                title: 'Apakah mendukung Flutter Web?',
                child: Text(
                  'Ya, gunakan AppScaleConfig.adaptive() atau AppScaleConfig.web() pada AppScaleInit.',
                ),
              ),
              AppAccordionItem(
                title: 'Bagaimana mengaktifkan Dark Mode?',
                child: Text(
                  'Pasang darkTheme: AppTheme.darkThemeFor(context) pada MaterialApp Anda.',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

