import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/feedback_and_navigation_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppDialogDemoPage extends StatelessWidget {
  const AppDialogDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppDialog Demo',
          style: Theme.of(
            context,
          ).textTheme.titleLarge,
        ),
        actions: const [
          DemoCodeActionButton(doc: dialogDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          DemoSectionHeader(
            title: '1. Dialog Variants',
            subtitle:
                'Klik tombol di bawah ini untuk melihat variasi AppDialog.',
            doc: dialogDoc,
            exampleIndex: 0,
            padding: EdgeInsets.only(bottom: AppSpacing.md),
          ),

          AppButton(
            text: 'Tampilkan Dialog INFO',
            variant: AppButtonVariant.solid,
            color: context.uiTheme.primary,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Informasi Penting',
                description: 'Aplikasi Anda sudah di-update ke versi terbaru.',
                variant: AppDialogVariant.info,
                textLeft: 'Kembali', // Sifatnya optional
                textRight: 'Mengerti',
                onRight: () => Navigator.of(context).pop(),
              );
            },
          ).paddingOnly(bottom: AppSpacing.md),

          AppButton(
            text: 'Tampilkan Dialog SUCCESS',
            variant: AppButtonVariant.solid,
            color: context.uiTheme.success,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Transaksi Berhasil',
                description: 'Pembayaran sebesar Rp 150.000 telah diterima.',
                variant: AppDialogVariant.success,
                textLeft: 'Kembali',
                textRight: 'Lihat Resi',
                onRight: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sedang memuat resi...')),
                  );
                },
              );
            },
          ).paddingOnly(bottom: AppSpacing.md),

          AppButton(
            text: 'Tampilkan Dialog WARNING',
            variant: AppButtonVariant.solid,
            color: context.uiTheme.warning,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Peringatan',
                description:
                    'Koneksi internet Anda tidak stabil. Beberapa fitur mungkin tidak berjalan lancar.',
                variant: AppDialogVariant.warning,
                textLeft: 'Batal', // Sifatnya optional
                textRight: 'Lanjutkan',
                onRight: () => Navigator.of(context).pop(),
              );
            },
          ).paddingOnly(bottom: AppSpacing.md),

          AppButton(
            text: 'Tampilkan Dialog ERROR',
            variant: AppButtonVariant.solid,
            color: context.uiTheme.danger,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Gagal Memuat Data',
                description:
                    'Server sedang mengalami gangguan, silakan coba beberapa saat lagi.',
                variant: AppDialogVariant.error,
                textLeft: 'Batal',
                textRight: 'Coba Lagi',
                onRight: () {
                  Navigator.of(context).pop();
                },
              );
            },
          ).paddingOnly(bottom: AppSpacing.xl),

          AppButton(
            text: 'Dialog Tanpa Deskripsi',
            variant: AppButtonVariant.outline,
            isMax: true,
            onPressed: () {
              showAppDialog(
                context,
                title: 'Konfirmasi Keluar',
                titleSize: 22,
                variant: AppDialogVariant.warning,
                textLeft: 'Batal',
                textRight: 'Keluar',
              );
            },
          ).paddingOnly(bottom: AppSpacing.xl),

          const DemoSectionHeader(
            title: '2. Dialog dengan Custom Content',
            doc: dialogDoc,
            exampleIndex: 1,
            titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          AppButton(
            text: 'Custom Content Dialog',
            variant: AppButtonVariant.outline,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Rate Aplikasi',
                description: 'Bagaimana pengalaman Anda sejauh ini?',
                variant: AppDialogVariant.info,
                content: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => const Icon(
                      Icons.star_border,
                      size: 36,
                      color: Colors.amber,
                    ),
                  ),
                ),
                textLeft: 'Nanti',
                textRight: 'Kirim',
                onRight: () => Navigator.of(context).pop(),
              );
            },
          ).paddingOnly(bottom: AppSpacing.md),

          AppButton(
            text: 'Dialog dengan Image URL',
            variant: AppButtonVariant.outline,
            isMax: true,
            onPressed: () {
              AppDialog.show(
                context,
                title: 'Promo Spesial!',
                description:
                    'Dapatkan diskon 50% untuk transaksi pertama Anda.',
                imageUrl:
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                imageHeight: 180,
                imageFit: BoxFit.cover,
                textRight: 'Klaim Sekarang',
                onRight: () => Navigator.of(context).pop(),
              );
            },
          ).paddingOnly(bottom: AppSpacing.xl),

          const DemoSectionHeader(
            title: '3. Interactive Image Viewer',
            doc: dialogDoc,
            exampleIndex: 2,
            titleStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          AppButton(
            text: 'Buka Fullscreen Image Viewer',
            variant: AppButtonVariant.solid,
            color: context.uiTheme.primary,
            isMax: true,
            icon: Icons.fullscreen,
            onPressed: () {
              AppImageViewerDialog.showOnline(
                context,
                imageUrl:
                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
              );
            },
          ),
        ],
      ),
    );
  }
}
