import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppBadgeDemoPage extends StatefulWidget {
  const AppBadgeDemoPage({super.key});

  @override
  State<AppBadgeDemoPage> createState() => _AppBadgeDemoPageState();
}

class _AppBadgeDemoPageState extends State<AppBadgeDemoPage> {
  final Set<String> _selectedFilters = {'Flutter'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Badge, Count & Chip',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: badgeAndChipDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Status Badges',
            doc: badgeAndChipDoc,
            exampleIndex: 0,
          ),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppBadge(label: 'Lunas', tone: AppBadgeTone.success, showDot: true),
              AppBadge(label: 'Menunggu', tone: AppBadgeTone.warning),
              AppBadge(
                label: 'Ditolak',
                tone: AppBadgeTone.danger,
                variant: AppBadgeVariant.solid,
              ),
              AppBadge(
                label: 'Info',
                tone: AppBadgeTone.info,
                icon: HeroIcons.informationCircle,
              ),
              AppBadge(
                label: 'Draft',
                tone: AppBadgeTone.neutral,
                variant: AppBadgeVariant.outline,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Count Badges',
            doc: badgeAndChipDoc,
            exampleIndex: 1,
          ),
          Row(
            children: [
              AppCountBadge(
                count: 5,
                child: HeroIcon(HeroIcons.bell, size: size(28)),
              ),
              SizedBox(width: AppSpacing.lg),
              AppCountBadge(
                count: 140,
                child: HeroIcon(HeroIcons.chatBubbleLeftRight, size: size(28)),
              ),
              SizedBox(width: AppSpacing.lg),
              AppCountBadge(
                count: 1,
                dotOnly: true,
                child: HeroIcon(HeroIcons.envelope, size: size(28)),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '3. Interactive Chips',
            doc: badgeAndChipDoc,
            exampleIndex: 1,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['Flutter', 'Dart', 'UI Kit', 'Mobile'].map((label) {
              final selected = _selectedFilters.contains(label);
              return AppChip(
                label: label,
                selected: selected,
                onSelected: (val) {
                  setState(() {
                    if (val) {
                      _selectedFilters.add(label);
                    } else {
                      _selectedFilters.remove(label);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

