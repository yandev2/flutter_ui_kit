import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../theme/theme.dart';
import 'app_image.dart';
import 'utils/offline_image.dart';

/// Bentuk avatar untuk [AppAvatar].
enum AppAvatarShape { circle, rounded }

/// Avatar pengguna dengan foto jaringan/lokal, fallback inisial otomatis,
/// indikator status online/offline, dan dukungan skeleton loading.
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? localImagePath;
  final String? name;
  final double? radius;
  final AppAvatarShape shape;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? borderWidth;
  final Color? borderColor;
  final bool showStatus;
  final bool isOnline;
  final Color? statusColor;
  final VoidCallback? onTap;
  final bool isLoading;

  const AppAvatar({
    super.key,
    this.imageUrl,
    this.localImagePath,
    this.name,
    this.radius,
    this.shape = AppAvatarShape.circle,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    this.borderWidth,
    this.borderColor,
    this.showStatus = false,
    this.isOnline = false,
    this.statusColor,
    this.onTap,
    this.isLoading = false,
  });

  String _extractInitials(String? rawName) {
    if (rawName == null || rawName.trim().isEmpty) return '?';
    final parts = rawName
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final resolvedRadius = radius ?? size(22);
    final diameter = resolvedRadius * 2;
    final resolvedBorderRadius = shape == AppAvatarShape.circle
        ? BorderRadius.circular(diameter)
        : BorderRadius.circular(borderRadius ?? size(10));

    final bgColor = backgroundColor ?? uiTheme.primary.withValues(alpha: 0.14);
    final fgColor = foregroundColor ?? uiTheme.primary;

    Widget inner;
    if (localImagePath != null && localImagePath!.trim().isNotEmpty) {
      inner = SizedBox(
        width: diameter,
        height: diameter,
        child: buildPathImage(
          imagePath: localImagePath!,
          fit: BoxFit.cover,
        ),
      );
    } else if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      inner = AppImage(
        imageUrl: imageUrl,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        errorIconSize: resolvedRadius * 0.9,
        errorBackgroundColor: bgColor,
        errorIconColor: fgColor,
      );
    } else {
      inner = Container(
        width: diameter,
        height: diameter,
        color: bgColor,
        alignment: Alignment.center,
        child: Text(
          _extractInitials(name),
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: fgColor,
            fontSize: resolvedRadius * 0.72,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    Widget avatar = Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        borderRadius: resolvedBorderRadius,
        border: borderWidth != null && borderWidth! > 0
            ? Border.all(
                color: borderColor ?? uiTheme.surface,
                width: borderWidth!,
              )
            : null,
      ),
      child: ClipRRect(
        borderRadius: resolvedBorderRadius,
        child: inner,
      ),
    );

    if (showStatus) {
      final dotSize = (diameter * 0.28).clamp(8.0, 14.0);
      final dotColor =
          statusColor ?? (isOnline ? uiTheme.success : uiTheme.disabledColor);
      avatar = Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
                border: Border.all(color: uiTheme.surface, width: size(1.5)),
              ),
            ),
          ),
        ],
      );
    }

    if (onTap != null && !isLoading) {
      avatar = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: avatar,
      );
    }

    if (isLoading) {
      return Skeletonizer(
        enabled: true,
        child: Skeleton.leaf(child: avatar),
      );
    }
    return avatar;
  }
}

/// Data item untuk [AppAvatarGroup].
class AppAvatarItem {
  final String? imageUrl;
  final String? name;

  const AppAvatarItem({this.imageUrl, this.name});
}

/// Tumpukan beberapa [AppAvatar] dengan indikator sisa `+N`.
class AppAvatarGroup extends StatelessWidget {
  final List<AppAvatarItem> items;
  final int maxVisible;
  final double? radius;
  final double? overlapRatio;
  final Color? borderColor;
  final VoidCallback? onOverflowTap;

  const AppAvatarGroup({
    super.key,
    required this.items,
    this.maxVisible = 4,
    this.radius,
    this.overlapRatio,
    this.borderColor,
    this.onOverflowTap,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final resolvedRadius = radius ?? size(18);
    final diameter = resolvedRadius * 2;
    final step = diameter * (1 - (overlapRatio ?? 0.3));

    final visible = items.take(maxVisible).toList();
    final overflowCount = items.length - visible.length;
    final totalDisplayed = visible.length + (overflowCount > 0 ? 1 : 0);

    if (totalDisplayed == 0) return const SizedBox.shrink();

    final totalWidth = diameter + (totalDisplayed - 1) * step;

    return SizedBox(
      width: totalWidth,
      height: diameter,
      child: Stack(
        children: [
          for (var i = 0; i < visible.length; i++)
            Positioned(
              left: i * step,
              child: AppAvatar(
                imageUrl: visible[i].imageUrl,
                name: visible[i].name,
                radius: resolvedRadius,
                borderWidth: size(2),
                borderColor: borderColor ?? uiTheme.surface,
              ),
            ),
          if (overflowCount > 0)
            Positioned(
              left: visible.length * step,
              child: GestureDetector(
                onTap: onOverflowTap,
                child: Container(
                  width: diameter,
                  height: diameter,
                  decoration: BoxDecoration(
                    color: uiTheme.borderColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: borderColor ?? uiTheme.surface,
                      width: size(2),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '+$overflowCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: uiTheme.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: resolvedRadius * 0.62,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
