import 'dart:async';

import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Kolom pencarian standalone bertema [UIComponentTheme] dengan *debounce*
/// otomatis, tombol hapus cepat, dan indikator loading opsional.
class AppSearchBar extends StatefulWidget {
  final String hint;
  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onDebouncedChanged;
  final Duration debounceDuration;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool isLoading;
  final bool enabled;
  final bool autofocus;
  final HeroIcons prefixIcon;
  final List<Widget>? trailingActions;
  final Color? fillColor;
  final double? borderRadius;

  const AppSearchBar({
    super.key,
    this.hint = 'Cari...',
    this.controller,
    this.initialValue,
    this.onChanged,
    this.onDebouncedChanged,
    this.debounceDuration = const Duration(milliseconds: 350),
    this.onSubmitted,
    this.onClear,
    this.isLoading = false,
    this.enabled = true,
    this.autofocus = false,
    this.prefixIcon = HeroIcons.magnifyingGlass,
    this.trailingActions,
    this.fillColor,
    this.borderRadius,
  }) : assert(
         controller == null || initialValue == null,
         'Cannot provide both controller and initialValue',
       );

  @override
  State<AppSearchBar> createState() => _AppSearchBarState();
}

class _AppSearchBarState extends State<AppSearchBar> {
  final FocusNode _focusNode = FocusNode();
  TextEditingController? _internalController;
  Timer? _debounceTimer;
  bool _isFocused = false;
  String _query = '';

  TextEditingController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController =
          TextEditingController(text: widget.initialValue ?? '');
    }
    _query = _effectiveController.text;
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() => _isFocused = _focusNode.hasFocus);
    }
  }

  @override
  void didUpdateWidget(covariant AppSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != null && _internalController != null) {
      _internalController!.dispose();
      _internalController = null;
    } else if (widget.controller == null && _internalController == null) {
      _internalController =
          TextEditingController(text: widget.initialValue ?? '');
    }
    _query = _effectiveController.text;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _internalController?.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    setState(() => _query = value);
    widget.onChanged?.call(value);

    if (widget.onDebouncedChanged != null) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(widget.debounceDuration, () {
        if (mounted) {
          widget.onDebouncedChanged!(value);
        }
      });
    }
  }

  void _handleClear() {
    _debounceTimer?.cancel();
    _effectiveController.clear();
    setState(() => _query = '');
    widget.onChanged?.call('');
    widget.onDebouncedChanged?.call('');
    widget.onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final radius = widget.borderRadius ?? size(10);
    final borderColor = _isFocused ? uiTheme.primary : uiTheme.borderColor;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: appFieldMinHeight()),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: size(12)),
        decoration: BoxDecoration(
          color: widget.fillColor ?? uiTheme.surface,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: borderColor,
            width: _isFocused ? size(1.4) : size(1),
          ),
        ),
        child: Row(
          children: [
            HeroIcon(
              widget.prefixIcon,
              size: size(20),
              color: _isFocused ? uiTheme.primary : uiTheme.hintColor,
            ),
            SizedBox(width: size(10)),
            Expanded(
              child: TextField(
                controller: _effectiveController,
                focusNode: _focusNode,
                enabled: widget.enabled,
                autofocus: widget.autofocus,
                textInputAction: TextInputAction.search,
                onChanged: _handleChanged,
                onSubmitted: widget.onSubmitted,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: uiTheme.onBackground,
                  fontSize: size(14),
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: uiTheme.hintColor,
                    fontSize: size(14),
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: appFieldVerticalPadding(),
                  ),
                  filled: false,
                ),
              ),
            ),
            if (widget.isLoading) ...[
              SizedBox(width: size(8)),
              SizedBox(
                width: size(16),
                height: size(16),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: uiTheme.primary,
                ),
              ),
            ] else if (_query.isNotEmpty) ...[
              SizedBox(width: size(6)),
              GestureDetector(
                onTap: widget.enabled ? _handleClear : null,
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: EdgeInsets.all(size(4)),
                  child: HeroIcon(
                    HeroIcons.xMark,
                    size: size(18),
                    color: uiTheme.hintColor,
                  ),
                ),
              ),
            ],
            if (widget.trailingActions != null &&
                widget.trailingActions!.isNotEmpty) ...[
              SizedBox(width: size(4)),
              ...widget.trailingActions!,
            ],
          ],
        ),
      ),
    );
  }
}

