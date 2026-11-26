import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/feedback_and_navigation_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppDetailAppbarDemoPage extends StatelessWidget {
  const AppDetailAppbarDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.uiTheme.background,
      body: CustomScrollView(
        slivers: [
          AppDetailAppbar(
            title: 'Detail Pembayaran',
            isBack: true,
            titleColor: Colors.amber,
            actions: const [
              DemoCodeActionButton(
                doc: detailAppbarDoc,
                iconColor: Colors.amber,
              ),
            ],
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: DemoSectionHeader(
                title: 'AppDetailAppbar Usage',
                subtitle: 'SliverAppBar lengkung untuk halaman detail',
                doc: detailAppbarDoc,
                padding: EdgeInsets.only(bottom: AppSpacing.xs),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.all(AppSpacing.md),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.md),
                  child: Container(
                    height: size(100),
                    decoration: BoxDecoration(
                      color: context.uiTheme.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: size(10),
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Konten Detail ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: context.uiTheme.onSurface,
                      ),
                    ),
                  ),
                );
              }, childCount: 10),
            ),
          ),
        ],
      ),
    );
  }
}
