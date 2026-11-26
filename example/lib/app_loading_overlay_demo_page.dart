import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/new_components_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppLoadingOverlayDemoPage extends StatefulWidget {
  const AppLoadingOverlayDemoPage({super.key});

  @override
  State<AppLoadingOverlayDemoPage> createState() =>
      _AppLoadingOverlayDemoPageState();
}

class _AppLoadingOverlayDemoPageState extends State<AppLoadingOverlayDemoPage> {
  bool _isLoading = false;

  Future<void> _triggerDeclarative() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      AppSnackbar.success(context, title: 'Proses selesai!');
    }
  }

  Future<void> _triggerImperative() async {
    AppLoadingOverlay.show(context, message: 'Memproses transaksi...');
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      AppLoadingOverlay.hide(context);
      AppSnackbar.success(context, title: 'Transaksi berhasil!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AppLoadingOverlay Demo',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [DemoCodeActionButton(doc: loadingOverlayDoc)],
      ),
      body: AppLoadingOverlay(
        isLoading: _isLoading,
        useBlur: true,
        message: 'Menyimpan perubahan...',
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.xl),
          children: [
            const DemoSectionHeader(
              title: '1. Wrapper Deklaratif (isLoading + Blur)',
              doc: loadingOverlayDoc,
              exampleIndex: 0,
            ),
            AppButton(
              text: 'Simulasi Overlay 2 Detik',
              isMax: true,
              onPressed: _triggerDeclarative,
            ),
            SizedBox(height: AppSpacing.xl),
            const DemoSectionHeader(
              title: '2. Imperatif (.show / .hide)',
              doc: loadingOverlayDoc,
              exampleIndex: 1,
            ),
            AppButton(
              text: 'Tampilkan Dialog Loading 2 Detik',
              variant: AppButtonVariant.outline,
              isMax: true,
              onPressed: _triggerImperative,
            ),
          ],
        ),
      ),
    );
  }
}

