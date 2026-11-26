import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Overlay loading penuh untuk memblokir interaksi sementara saat proses async berjalan.
class AppLoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;
  final String? message;
  final Color? barrierColor;
  final Color? indicatorColor;
  final bool useBlur;
  final double blurSigma;
  final Widget? customIndicator;

  const AppLoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
    this.message,
    this.barrierColor,
    this.indicatorColor,
    this.useBlur = false,
    this.blurSigma = 3.0,
    this.customIndicator,
  });

  /// Helper imperatif untuk menampilkan overlay loading via [showDialog].
  static Future<void> show(
    BuildContext context, {
    String? message,
    bool barrierDismissible = false,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: Colors.black.withValues(alpha: 0.45),
      builder: (ctx) => PopScope(
        canPop: barrierDismissible,
        child: Center(child: _LoadingCard(message: message)),
      ),
    );
  }

  /// Menutup overlay loading yang dibuka melalui [AppLoadingOverlay.show].
  static void hide(BuildContext context) {
    final navigator = Navigator.of(context, rootNavigator: true);
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: AbsorbPointer(
              absorbing: true,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (useBlur)
                    BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: blurSigma,
                        sigmaY: blurSigma,
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ColoredBox(
                    color: barrierColor ?? Colors.black.withValues(alpha: 0.45),
                    child: Center(
                      child: customIndicator ??
                          _LoadingCard(
                            message: message,
                            indicatorColor: indicatorColor,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _LoadingCard extends StatelessWidget {
  final String? message;
  final Color? indicatorColor;

  const _LoadingCard({this.message, this.indicatorColor});

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    return Material(
      color: uiTheme.surface,
      elevation: 4,
      borderRadius: BorderRadius.circular(size(16)),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size(16)),
          border: Border.all(color: uiTheme.borderColor),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size(32),
              height: size(32),
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: indicatorColor ?? uiTheme.primary,
              ),
            ),
            if (message != null && message!.isNotEmpty) ...[
              SizedBox(height: sizeHeight(12)),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: uiTheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

