import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Panel akordeon / expansion tile bertema [UIComponentTheme].
class AppAccordion extends StatefulWidget {
  final String title;
  final String? subtitle;
  final HeroIcons? leadingIcon;
  final Widget child;
  final bool initiallyExpanded;
  final bool? expanded;
  final ValueChanged<bool>? onExpansionChanged;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? headerPadding;
  final EdgeInsetsGeometry? contentPadding;

  const AppAccordion({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    required this.child,
    this.initiallyExpanded = false,
    this.expanded,
    this.onExpansionChanged,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.headerPadding,
    this.contentPadding,
  });

  @override
  State<AppAccordion> createState() => _AppAccordionState();
}

class _AppAccordionState extends State<AppAccordion>
    with SingleTickerProviderStateMixin {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.expanded ?? widget.initiallyExpanded;
  }

  @override
  void didUpdateWidget(covariant AppAccordion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.expanded != null && widget.expanded != _isExpanded) {
      _isExpanded = widget.expanded!;
    }
  }

  void _toggle() {
    final next = !_isExpanded;
    if (widget.expanded == null) {
      setState(() => _isExpanded = next);
    }
    widget.onExpansionChanged?.call(next);
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final radius = widget.borderRadius ?? size(12);
    final resolvedBorder = _isExpanded
        ? (widget.borderColor ?? uiTheme.primary.withValues(alpha: 0.5))
        : (widget.borderColor ?? uiTheme.borderColor);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? uiTheme.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: resolvedBorder, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(radius),
            child: InkWell(
              onTap: _toggle,
              borderRadius: BorderRadius.circular(radius),
              child: Padding(
                padding: widget.headerPadding ??
                    EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: sizeHeight(14),
                    ),
                child: Row(
                  children: [
                    if (widget.leadingIcon != null) ...[
                      HeroIcon(
                        widget.leadingIcon!,
                        size: size(20),
                        color: _isExpanded
                            ? uiTheme.primary
                            : uiTheme.hintColor,
                      ),
                      SizedBox(width: size(12)),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: uiTheme.onSurface,
                              fontSize: size(14),
                            ),
                          ),
                          if (widget.subtitle != null) ...[
                            SizedBox(height: sizeHeight(2)),
                            Text(
                              widget.subtitle!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: uiTheme.hintColor,
                                fontSize: size(12),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(width: size(8)),
                    AnimatedRotation(
                      turns: _isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: HeroIcon(
                        HeroIcons.chevronDown,
                        size: size(18),
                        color: _isExpanded
                            ? uiTheme.primary
                            : uiTheme.hintColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Divider(height: 1, color: uiTheme.borderColor),
                Padding(
                  padding: widget.contentPadding ?? EdgeInsets.all(AppSpacing.md),
                  child: widget.child,
                ),
              ],
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}

/// Data item untuk [AppAccordionGroup].
class AppAccordionItem {
  final String title;
  final String? subtitle;
  final HeroIcons? leadingIcon;
  final Widget child;

  const AppAccordionItem({
    required this.title,
    this.subtitle,
    this.leadingIcon,
    required this.child,
  });
}

/// Kumpulan [AppAccordion] dengan opsi hanya satu item terbuka ([allowMultiple] = false).
class AppAccordionGroup extends StatefulWidget {
  final List<AppAccordionItem> items;
  final bool allowMultiple;
  final int? initialExpandedIndex;
  final double? spacing;

  const AppAccordionGroup({
    super.key,
    required this.items,
    this.allowMultiple = false,
    this.initialExpandedIndex,
    this.spacing,
  });

  @override
  State<AppAccordionGroup> createState() => _AppAccordionGroupState();
}

class _AppAccordionGroupState extends State<AppAccordionGroup> {
  final Set<int> _expandedIndices = {};

  @override
  void initState() {
    super.initState();
    if (widget.initialExpandedIndex != null &&
        widget.initialExpandedIndex! >= 0 &&
        widget.initialExpandedIndex! < widget.items.length) {
      _expandedIndices.add(widget.initialExpandedIndex!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gap = widget.spacing ?? sizeHeight(10);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.items.length; i++) ...[
          if (i > 0) SizedBox(height: gap),
          AppAccordion(
            title: widget.items[i].title,
            subtitle: widget.items[i].subtitle,
            leadingIcon: widget.items[i].leadingIcon,
            expanded: _expandedIndices.contains(i),
            onExpansionChanged: (open) {
              setState(() {
                if (open) {
                  if (!widget.allowMultiple) {
                    _expandedIndices.clear();
                  }
                  _expandedIndices.add(i);
                } else {
                  _expandedIndices.remove(i);
                }
              });
            },
            child: widget.items[i].child,
          ),
        ],
      ],
    );
  }
}

