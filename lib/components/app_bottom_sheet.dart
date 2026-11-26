import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';
import 'app_button.dart';
import 'app_dialog.dart';

/// Item aksi untuk [AppBottomSheet.actions].
class AppBottomSheetAction {
  final String label;
  final String? subtitle;
  final HeroIcons? icon;
  final bool isDestructive;
  final VoidCallback onTap;

  const AppBottomSheetAction({
    required this.label,
    this.subtitle,
    this.icon,
    this.isDestructive = false,
    required this.onTap,
  });
}

/// Modal Bottom Sheet bertema [UIComponentTheme] dengan drag handle, header judul,
/// dukungan scroll aman keyboard, serta preset action sheet & konfirmasi.
class AppBottomSheet extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final Widget child;
  final List<Widget>? actions;
  final bool showDragHandle;
  final bool showCloseButton;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const AppBottomSheet({
    super.key,
    this.title,
    this.subtitle,
    required this.child,
    this.actions,
    this.showDragHandle = true,
    this.showCloseButton = true,
    this.padding,
    this.backgroundColor,
  });

  /// Menampilkan modal bottom sheet custom.
  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    String? subtitle,
    required Widget child,
    List<Widget>? actions,
    bool showDragHandle = true,
    bool showCloseButton = true,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
    double maxHeightFactor = 0.88,
    EdgeInsetsGeometry? padding,
    Color? backgroundColor,
  }) {
    final uiTheme = context.uiTheme;
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor ?? uiTheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (sheetContext) {
        final bottomInset = MediaQuery.viewInsetsOf(sheetContext).bottom;
        final maxHeight =
            MediaQuery.sizeOf(sheetContext).height * maxHeightFactor;

        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: SafeArea(
              top: false,
              child: AppBottomSheet(
                title: title,
                subtitle: subtitle,
                actions: actions,
                showDragHandle: showDragHandle,
                showCloseButton: showCloseButton,
                padding: padding,
                backgroundColor: backgroundColor,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }

  /// Menampilkan daftar menu aksi (Action Sheet).
  static Future<void> showActions(
    BuildContext context, {
    String? title,
    String? subtitle,
    required List<AppBottomSheetAction> items,
    String? cancelText = 'Batal',
  }) {
    return show<void>(
      context,
      title: title,
      subtitle: subtitle,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...items.map((item) {
            final uiTheme = context.uiTheme;
            final color = item.isDestructive
                ? uiTheme.danger
                : uiTheme.onSurface;
            return ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              leading: item.icon != null
                  ? HeroIcon(item.icon!, color: color, size: size(22))
                  : null,
              title: Text(
                item.label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: item.subtitle != null
                  ? Text(
                      item.subtitle!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: uiTheme.hintColor,
                      ),
                    )
                  : null,
              onTap: () {
                Navigator.of(context).pop();
                item.onTap();
              },
            );
          }),
          if (cancelText != null) ...[
            SizedBox(height: AppSpacing.sm),
            AppButton(
              text: cancelText,
              variant: AppButtonVariant.outline,
              isMax: true,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ],
      ),
    );
  }

  /// Menampilkan bottom sheet konfirmasi cepat yang selaras dengan [AppDialogVariant].
  static Future<bool?> confirm(
    BuildContext context, {
    AppDialogVariant variant = AppDialogVariant.warning,
    required String title,
    String? description,
    String cancelText = 'Batal',
    String confirmText = 'Lanjutkan',
    VoidCallback? onConfirm,
  }) {
    final uiTheme = context.uiTheme;
    Color accent;
    HeroIcons icon;
    switch (variant) {
      case AppDialogVariant.success:
        accent = uiTheme.success;
        icon = HeroIcons.checkCircle;
      case AppDialogVariant.error:
        accent = uiTheme.danger;
        icon = HeroIcons.exclamationCircle;
      case AppDialogVariant.warning:
        accent = uiTheme.warning;
        icon = HeroIcons.exclamationTriangle;
      case AppDialogVariant.info:
        accent = uiTheme.primary;
        icon = HeroIcons.informationCircle;
    }

    return show<bool>(
      context,
      showCloseButton: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(size(12)),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: HeroIcon(icon, color: accent, size: size(32)),
          ),
          SizedBox(height: sizeHeight(12)),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: uiTheme.onSurface,
            ),
          ),
          if (description != null) ...[
            SizedBox(height: sizeHeight(6)),
            Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: uiTheme.hintColor,
                height: 1.4,
              ),
            ),
          ],
          SizedBox(height: sizeHeight(20)),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: cancelText,
                  variant: AppButtonVariant.outline,
                  isMax: true,
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
              SizedBox(width: size(12)),
              Expanded(
                child: AppButton(
                  text: confirmText,
                  color: accent,
                  isMax: true,
                  onPressed: () {
                    Navigator.of(context).pop(true);
                    onConfirm?.call();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final resolvedPadding = padding ??
        EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.lg,
        );

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? uiTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showDragHandle)
            Padding(
              padding: EdgeInsets.only(top: sizeHeight(10), bottom: sizeHeight(6)),
              child: Center(
                child: Container(
                  width: size(40),
                  height: sizeHeight(4),
                  decoration: BoxDecoration(
                    color: uiTheme.borderColor,
                    borderRadius: BorderRadius.circular(AppRadius.circular),
                  ),
                ),
              ),
            ),
          if (title != null || showCloseButton)
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.md,
                sizeHeight(6),
                AppSpacing.sm,
                sizeHeight(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (title != null)
                          Text(
                            title!,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: uiTheme.onSurface,
                            ),
                          ),
                        if (subtitle != null) ...[
                          SizedBox(height: sizeHeight(2)),
                          Text(
                            subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: uiTheme.hintColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (showCloseButton)
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: HeroIcon(
                        HeroIcons.xMark,
                        color: uiTheme.hintColor,
                        size: size(20),
                      ),
                    ),
                ],
              ),
            ),
          if (title != null) Divider(height: 1, color: uiTheme.borderColor),
          Flexible(
            child: SingleChildScrollView(
              padding: resolvedPadding.add(
                EdgeInsets.only(top: title != null ? AppSpacing.md : sizeHeight(8)),
              ),
              child: child,
            ),
          ),
          if (actions != null && actions!.isNotEmpty) ...[
            Divider(height: 1, color: uiTheme.borderColor),
            Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  for (var i = 0; i < actions!.length; i++) ...[
                    if (i > 0) SizedBox(width: size(12)),
                    Expanded(child: actions![i]),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

