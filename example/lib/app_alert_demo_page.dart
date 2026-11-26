import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppAlertDemoPage extends StatefulWidget {
  const AppAlertDemoPage({super.key});

  @override
  State<AppAlertDemoPage> createState() => _AppAlertDemoPageState();
}

class _AppAlertDemoPageState extends State<AppAlertDemoPage> {
  bool _showDismissible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AppAlert Demo', style: Theme.of(context).textTheme.titleLarge),
        actions: const [DemoCodeActionButton(doc: alertDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. Variants & Styles',
            doc: alertDoc,
            exampleIndex: 0,
          ),
          AppAlert(
            variant: AppAlertVariant.info,
            style: AppAlertStyle.smooth,
            title: 'Verifikasi Email Diperlukan',
            description:
                'Cek kotak masuk Anda untuk mengaktifkan fitur penarikan.',
            actionLabel: 'Kirim Ulang',
            onAction: () =>
                AppSnackbar.info(context, title: 'Email verifikasi dikirim'),
          ),
          SizedBox(height: AppSpacing.md),
          const AppAlert(
            variant: AppAlertVariant.success,
            style: AppAlertStyle.smooth,
            title: 'Akun Terverifikasi',
            description: 'Semua fitur transaksi sekarang sudah aktif.',
          ),
          SizedBox(height: AppSpacing.md),
          const AppAlert(
            variant: AppAlertVariant.warning,
            style: AppAlertStyle.outline,
            title: 'Masa Aktif Hampir Habis',
            description: 'Langganan Anda berakhir dalam 3 hari.',
          ),
          SizedBox(height: AppSpacing.md),
          if (_showDismissible)
            AppAlert(
              variant: AppAlertVariant.error,
              style: AppAlertStyle.solid,
              title: 'Sinkronisasi Gagal',
              description: 'Klik ikon silang di kanan untuk menutup alert ini.',
              dismissible: true,
              onDismissed: () => setState(() => _showDismissible = false),
            )
          else
            AppButton(
              text: 'Tampilkan Lagi Solid Error Alert',
              variant: AppButtonVariant.outline,
              onPressed: () => setState(() => _showDismissible = true),
            ),
        ],
      ),
    );
  }
}

