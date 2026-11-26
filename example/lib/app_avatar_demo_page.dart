import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppAvatarDemoPage extends StatelessWidget {
  const AppAvatarDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppAvatar & Group',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: avatarDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Avatar Foto, Inisial & Status',
            doc: avatarDoc,
            exampleIndex: 0,
          ),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: const [
              AppAvatar(
                imageUrl: 'https://i.pravatar.cc/150?img=3',
                name: 'Ryan Pratama',
                showStatus: true,
                isOnline: true,
              ),
              AppAvatar(
                name: 'Andi Wijaya',
                showStatus: true,
                isOnline: false,
              ),
              AppAvatar(
                name: 'Siti Aminah',
                shape: AppAvatarShape.rounded,
                radius: 26,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Avatar Group (Stack)',
            doc: avatarDoc,
            exampleIndex: 1,
          ),
          AppAvatarGroup(
            maxVisible: 3,
            items: const [
              AppAvatarItem(
                name: 'Ryan Pratama',
                imageUrl: 'https://i.pravatar.cc/150?img=3',
              ),
              AppAvatarItem(name: 'Siti Aminah'),
              AppAvatarItem(name: 'Budi Santoso'),
              AppAvatarItem(name: 'Dewi Lestari'),
              AppAvatarItem(name: 'Andi Wijaya'),
            ],
            onOverflowTap: () {
              AppSnackbar.info(context, title: 'Total 5 anggota tim');
            },
          ),
        ],
      ),
    );
  }
}

