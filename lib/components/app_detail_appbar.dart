import 'package:material_ui/material_ui.dart';
import 'package:heroicons/heroicons.dart';
import '../ui_component_flutter.dart';

class AppDetailAppbar extends StatelessWidget {
  final String title;
  final bool isBack;
  final VoidCallback? onBack;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? titleColor;

  const AppDetailAppbar({
    super.key,
    required this.title,
    this.isBack = true,
    this.onBack,
    this.actions,
    this.backgroundColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final bgColor = backgroundColor ?? uiTheme.primary;
    final resolvedTitleColor = titleColor ?? uiTheme.onPrimary;

    return SliverAppBar(
      pinned: true,
      toolbarHeight: 0,
      collapsedHeight: 0,
      expandedHeight: size(75),
      backgroundColor: bgColor,
      leading: null,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          bottom: false,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: size(16)),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: resolvedTitleColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              if (isBack)
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: size(14), left: size(16)),
                    child: GestureDetector(
                      onTap: onBack ?? () => Navigator.maybePop(context),
                      behavior: HitTestBehavior.opaque,
                      child: HeroIcon(
                        HeroIcons.arrowLeft,
                        size: size(20),
                        color: resolvedTitleColor,
                      ),
                    ),
                  ),
                ),
              if (actions != null && actions!.isNotEmpty)
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.only(top: size(4), right: size(8)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: actions!,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(size(30)),
        child: Container(
          height: size(30),
          width: double.infinity,
          decoration: BoxDecoration(
            color: uiTheme.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(size(20))),
          ),
        ),
      ),
    );
  }
}
