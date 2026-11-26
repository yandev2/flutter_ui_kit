import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppStateViewDemoPage extends StatelessWidget {
  const AppStateViewDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Empty & Error State',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: stateViewDoc)],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.xl),
        children: [
          const DemoSectionHeader(
            title: '1. AppEmptyState',
            doc: stateViewDoc,
            exampleIndex: 0,
          ),
          AppCard(
            child: AppEmptyState(
              title: 'Belum Ada Transaksi',
              description:
                  'Transaksi yang Anda buat akan muncul di halaman ini.',
              actionText: 'Buat Transaksi',
              onAction: () =>
                  AppSnackbar.info(context, title: 'Navigasi ke buat transaksi'),
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          const DemoSectionHeader(
            title: '2. AppErrorState',
            doc: stateViewDoc,
            exampleIndex: 1,
          ),
          AppCard(
            child: AppErrorState(
              title: 'Gagal Memuat Data',
              description:
                  'Periksa koneksi internet Anda lalu coba beberapa saat lagi.',
              retryText: 'Muat Ulang',
              onRetry: () =>
                  AppSnackbar.success(context, title: 'Memuat ulang data...'),
            ),
          ),
        ],
      ),
    );
  }
}

