import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppBottomSheetDemoPage extends StatelessWidget {
  const AppBottomSheetDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppBottomSheet Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: bottomSheetDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Custom Content Bottom Sheet',
            doc: bottomSheetDoc,
            exampleIndex: 0,
          ),
          AppButton(
            text: 'Buka Form Filter Sheet',
            isMax: true,
            onPressed: () {
              AppBottomSheet.show(
                context,
                title: 'Filter Transaksi',
                subtitle: 'Sesuaikan kriteria yang ingin ditampilkan',
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppTextField(
                      title: 'Kata Kunci',
                      hint: 'Nomor invoice / nama pelanggan',
                    ),
                    SizedBox(height: AppSpacing.md),
                    AppButton(
                      text: 'Terapkan Filter',
                      isMax: true,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. Action Sheet & Konfirmasi',
            doc: bottomSheetDoc,
            exampleIndex: 1,
          ),
          AppButton(
            text: 'Buka Action Sheet',
            variant: AppButtonVariant.outline,
            isMax: true,
            onPressed: () {
              AppBottomSheet.showActions(
                context,
                title: 'Opsi Dokumen',
                items: [
                  AppBottomSheetAction(
                    label: 'Bagikan Tautan',
                    icon: HeroIcons.share,
                    onTap: () =>
                        AppSnackbar.info(context, title: 'Tautan dibagikan'),
                  ),
                  AppBottomSheetAction(
                    label: 'Unduh PDF',
                    icon: HeroIcons.arrowDownTray,
                    onTap: () =>
                        AppSnackbar.success(context, title: 'Mengunduh PDF'),
                  ),
                  AppBottomSheetAction(
                    label: 'Hapus Dokumen',
                    icon: HeroIcons.trash,
                    isDestructive: true,
                    onTap: () =>
                        AppSnackbar.error(context, title: 'Dokumen dihapus'),
                  ),
                ],
              );
            },
          ),
          SizedBox(height: AppSpacing.md),
          AppButton(
            text: 'Buka Konfirmasi Hapus',
            color: context.uiTheme.danger,
            isMax: true,
            onPressed: () {
              AppBottomSheet.confirm(
                context,
                variant: AppDialogVariant.error,
                title: 'Hapus Item?',
                description: 'Data yang dihapus tidak dapat dikembalikan.',
                confirmText: 'Ya, Hapus',
                onConfirm: () =>
                    AppSnackbar.success(context, title: 'Item dihapus'),
              );
            },
          ),
        ],
      ),
    );
  }
}

