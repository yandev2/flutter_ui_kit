import 'dart:async';

import 'package:flutter/services.dart';
import 'package:heroicons/heroicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';

/// Satu contoh kode lengkap beserta penjelasannya.
class CodeExampleItem {
  final String label;
  final String description;
  final String code;

  const CodeExampleItem({
    required this.label,
    required this.description,
    required this.code,
  });
}

/// Dokumentasi parameter penting pada suatu komponen.
class ParamDoc {
  final String name;
  final String type;
  final String description;

  const ParamDoc({
    required this.name,
    required this.type,
    required this.description,
  });
}

/// Kumpulan dokumentasi dan contoh kode untuk satu halaman demo.
class ComponentDoc {
  final String title;
  final String importStatement;
  final String summary;
  final List<CodeExampleItem> examples;
  final List<ParamDoc> keyParameters;

  const ComponentDoc({
    required this.title,
    this.importStatement =
        "import 'package:ui_component_flutter/ui_component_flutter.dart';",
    required this.summary,
    required this.examples,
    this.keyParameters = const [],
  });
}

/// Tombol ikon standar di AppBar / SliverAppBar untuk membuka [CodePreviewDialog].
class DemoCodeActionButton extends StatelessWidget {
  final ComponentDoc doc;
  final int initialIndex;
  final Color? iconColor;

  const DemoCodeActionButton({
    super.key,
    required this.doc,
    this.initialIndex = 0,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Lihat Kode & Penjelasan',
      icon: HeroIcon(
        HeroIcons.codeBracket,
        color: iconColor ?? Theme.of(context).appBarTheme.foregroundColor,
        size: size(22),
      ),
      onPressed: () {
        CodePreviewDialog.show(
          context,
          doc: doc,
          initialIndex: initialIndex,
        );
      },
    );
  }
}

/// Header section demo dengan tombol mini "Kode" yang langsung membuka contoh terkait.
class DemoSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final ComponentDoc doc;
  final int exampleIndex;
  final TextStyle? titleStyle;
  final Color? subtitleColor;
  final Color? buttonColor;
  final EdgeInsetsGeometry? padding;

  const DemoSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    required this.doc,
    this.exampleIndex = 0,
    this.titleStyle,
    this.subtitleColor,
    this.buttonColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final accent = buttonColor ?? uiTheme.primary;

    return Padding(
      padding: padding ?? EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: titleStyle ??
                      theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: uiTheme.onBackground,
                      ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: size(4)),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: subtitleColor ?? uiTheme.hintColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: size(8)),
          Material(
            color: accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(size(999)),
            child: InkWell(
              borderRadius: BorderRadius.circular(size(999)),
              onTap: () {
                CodePreviewDialog.show(
                  context,
                  doc: doc,
                  initialIndex: exampleIndex,
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: size(10),
                  vertical: size(5),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size(999)),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    HeroIcon(
                      HeroIcons.codeBracket,
                      size: size(14),
                      color: accent,
                    ),
                    SizedBox(width: size(4)),
                    Text(
                      'Kode',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dialog interaktif berisi penjelasan komponen, parameter penting, contoh kode,
/// dan tombol salin ke clipboard.
class CodePreviewDialog extends StatefulWidget {
  final ComponentDoc doc;
  final int initialIndex;

  const CodePreviewDialog({
    super.key,
    required this.doc,
    this.initialIndex = 0,
  });

  static Future<void> show(
    BuildContext context, {
    required ComponentDoc doc,
    int initialIndex = 0,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => CodePreviewDialog(
        doc: doc,
        initialIndex: initialIndex,
      ),
    );
  }

  @override
  State<CodePreviewDialog> createState() => _CodePreviewDialogState();
}

class _CodePreviewDialogState extends State<CodePreviewDialog> {
  late int _selectedIndex;
  bool _copiedCode = false;
  bool _copiedImport = false;
  bool _showParams = false;
  Timer? _codeTimer;
  Timer? _importTimer;
  final ScrollController _codeScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final maxIdx =
        widget.doc.examples.isEmpty ? 0 : widget.doc.examples.length - 1;
    _selectedIndex = widget.initialIndex.clamp(0, maxIdx);
  }

  @override
  void dispose() {
    _codeTimer?.cancel();
    _importTimer?.cancel();
    _codeScrollController.dispose();
    super.dispose();
  }

  Future<void> _copyCode(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    _codeTimer?.cancel();
    setState(() => _copiedCode = true);
    _codeTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copiedCode = false);
    });
  }

  Future<void> _copyImport() async {
    await Clipboard.setData(ClipboardData(text: widget.doc.importStatement));
    if (!mounted) return;
    _importTimer?.cancel();
    setState(() => _copiedImport = true);
    _importTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copiedImport = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final uiTheme = context.uiTheme;
    final theme = Theme.of(context);
    final screenSize = MediaQuery.sizeOf(context);
    final activeExample = widget.doc.examples[_selectedIndex];

    return Dialog(
      backgroundColor: uiTheme.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: size(16),
        vertical: size(24),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(size(16)),
        side: BorderSide(color: uiTheme.borderColor),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 740,
          maxHeight: screenSize.height * 0.88,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(theme, uiTheme),
            Divider(height: 1, color: uiTheme.borderColor),
            if (widget.doc.examples.length > 1) ...[
              Padding(
                padding: EdgeInsets.fromLTRB(
                  size(16),
                  size(10),
                  size(16),
                  size(10),
                ),
                child: _buildExampleSelector(theme, uiTheme),
              ),
              Divider(height: 1, color: uiTheme.borderColor),
            ],
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(size(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      widget.doc.summary,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: uiTheme.onSurface,
                        height: 1.45,
                      ),
                    ),
                    SizedBox(height: size(12)),
                    _buildImportBar(theme, uiTheme),
                    SizedBox(height: size(14)),
                    _buildExampleDescription(theme, uiTheme, activeExample),
                    SizedBox(height: size(12)),
                    _buildCodeBlock(theme, uiTheme, activeExample.code),
                    if (widget.doc.keyParameters.isNotEmpty) ...[
                      SizedBox(height: size(14)),
                      _buildKeyParameters(theme, uiTheme),
                    ],
                  ],
                ),
              ),
            ),
            Divider(height: 1, color: uiTheme.borderColor),
            _buildFooter(theme, uiTheme, activeExample.code),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, UIComponentTheme uiTheme) {
    return Padding(
      padding: EdgeInsets.fromLTRB(size(16), size(14), size(10), size(14)),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(size(8)),
            decoration: BoxDecoration(
              color: uiTheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(size(10)),
            ),
            child: HeroIcon(
              HeroIcons.codeBracket,
              color: uiTheme.primary,
              size: size(20),
            ),
          ),
          SizedBox(width: size(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.doc.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: uiTheme.onSurface,
                  ),
                ),
                Text(
                  'Penjelasan & Contoh Kode Siap Pakai',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: uiTheme.hintColor,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Tutup',
            onPressed: () => Navigator.of(context).pop(),
            icon: HeroIcon(
              HeroIcons.xMark,
              color: uiTheme.hintColor,
              size: size(20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImportBar(ThemeData theme, UIComponentTheme uiTheme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size(12), vertical: size(8)),
      decoration: BoxDecoration(
        color: uiTheme.background,
        borderRadius: BorderRadius.circular(size(10)),
        border: Border.all(color: uiTheme.borderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectableText(
                widget.doc.importStatement,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: size(12),
                  color: uiTheme.onSurface,
                ),
              ),
            ),
          ),
          SizedBox(width: size(8)),
          InkWell(
            onTap: _copyImport,
            borderRadius: BorderRadius.circular(size(6)),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size(6),
                vertical: size(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _copiedImport ? Icons.check : Icons.copy,
                    size: size(15),
                    color: _copiedImport ? uiTheme.success : uiTheme.primary,
                  ),
                  SizedBox(width: size(4)),
                  Text(
                    _copiedImport ? 'Tersalin' : 'Import',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: _copiedImport ? uiTheme.success : uiTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExampleSelector(ThemeData theme, UIComponentTheme uiTheme) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.doc.examples.length, (index) {
          final isSelected = index == _selectedIndex;
          return Padding(
            padding: EdgeInsets.only(right: size(8)),
            child: ChoiceChip(
              label: Text(widget.doc.examples[index].label),
              selected: isSelected,
              showCheckmark: false,
              selectedColor: uiTheme.primary,
              backgroundColor: uiTheme.background,
              side: BorderSide(
                color: isSelected ? uiTheme.primary : uiTheme.borderColor,
              ),
              labelStyle: theme.textTheme.labelMedium?.copyWith(
                color: isSelected ? uiTheme.onPrimary : uiTheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
              onSelected: (_) {
                setState(() {
                  _selectedIndex = index;
                  _copiedCode = false;
                });
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _buildExampleDescription(
    ThemeData theme,
    UIComponentTheme uiTheme,
    CodeExampleItem item,
  ) {
    return Container(
      padding: EdgeInsets.all(size(12)),
      decoration: BoxDecoration(
        color: uiTheme.info.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(size(10)),
        border: Border.all(color: uiTheme.info.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeroIcon(
            HeroIcons.informationCircle,
            color: uiTheme.info,
            size: size(18),
          ),
          SizedBox(width: size(8)),
          Expanded(
            child: Text(
              item.description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: uiTheme.onSurface,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeBlock(
    ThemeData theme,
    UIComponentTheme uiTheme,
    String code,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(size(12)),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: size(12),
              vertical: size(8),
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF1E293B),
              borderRadius: BorderRadius.vertical(top: Radius.circular(11)),
            ),
            child: Row(
              children: [
                Text(
                  'dart',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: size(11),
                    color: const Color(0xFF94A3B8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: () => _copyCode(code),
                  borderRadius: BorderRadius.circular(size(6)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size(8),
                      vertical: size(2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _copiedCode ? Icons.check : Icons.copy,
                          size: size(14),
                          color: _copiedCode
                              ? const Color(0xFF4ADE80)
                              : const Color(0xFFE2E8F0),
                        ),
                        SizedBox(width: size(4)),
                        Text(
                          _copiedCode ? 'Tersalin!' : 'Salin',
                          style: TextStyle(
                            fontSize: size(12),
                            color: _copiedCode
                                ? const Color(0xFF4ADE80)
                                : const Color(0xFFE2E8F0),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 280),
            child: Scrollbar(
              controller: _codeScrollController,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: _codeScrollController,
                padding: EdgeInsets.all(size(14)),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SelectableText.rich(
                    _highlightDart(code),
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: size(12.5),
                      height: 1.5,
                      color: const Color(0xFFE2E8F0),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyParameters(ThemeData theme, UIComponentTheme uiTheme) {
    return Container(
      decoration: BoxDecoration(
        color: uiTheme.background,
        borderRadius: BorderRadius.circular(size(10)),
        border: Border.all(color: uiTheme.borderColor),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(size(10)),
            onTap: () => setState(() => _showParams = !_showParams),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size(12),
                vertical: size(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Parameter Utama (${widget.doc.keyParameters.length})',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: uiTheme.onSurface,
                      ),
                    ),
                  ),
                  Icon(
                    _showParams
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: uiTheme.hintColor,
                  ),
                ],
              ),
            ),
          ),
          if (_showParams) ...[
            Divider(height: 1, color: uiTheme.borderColor),
            Padding(
              padding: EdgeInsets.all(size(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.doc.keyParameters.map((param) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: size(8)),
                    child: RichText(
                      text: TextSpan(
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: uiTheme.onSurface,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text: param.name,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                              color: uiTheme.primary,
                            ),
                          ),
                          TextSpan(
                            text: ' (${param.type})',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              color: uiTheme.hintColor,
                            ),
                          ),
                          TextSpan(text: ' — ${param.description}'),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFooter(
    ThemeData theme,
    UIComponentTheme uiTheme,
    String code,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size(16), vertical: size(12)),
      child: Row(
        children: [
          if (_copiedCode)
            Expanded(
              child: Row(
                children: [
                  Icon(Icons.check_circle,
                      color: uiTheme.success, size: size(18)),
                  SizedBox(width: size(6)),
                  Flexible(
                    child: Text(
                      'Kode disalin ke clipboard',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: uiTheme.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            const Spacer(),
          AppButton(
            text: 'Tutup',
            variant: AppButtonVariant.outline,
            size: AppButtonSize.small,
            onPressed: () => Navigator.of(context).pop(),
          ),
          SizedBox(width: size(8)),
          AppButton(
            text: _copiedCode ? 'Tersalin!' : 'Salin Kode',
            icon: _copiedCode ? Icons.check : Icons.copy,
            color: _copiedCode ? uiTheme.success : uiTheme.primary,
            size: AppButtonSize.small,
            onPressed: () => _copyCode(code),
          ),
        ],
      ),
    );
  }

  static final RegExp _tokenRegex = RegExp(
    r'''//[^\n]*|'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*"|\b(?:import|export|class|extends|with|implements|final|const|var|void|bool|int|double|num|String|List|Map|Set|Widget|BuildContext|State|StatefulWidget|StatelessWidget|Future|async|await|return|if|else|for|in|true|false|null|required|super|this|new)\b|\b[A-Z][A-Za-z0-9_]*\b|\b\d+(?:\.\d+)?\b''',
  );

  static const Set<String> _keywords = {
    'import',
    'export',
    'class',
    'extends',
    'with',
    'implements',
    'final',
    'const',
    'var',
    'void',
    'bool',
    'int',
    'double',
    'num',
    'String',
    'List',
    'Map',
    'Set',
    'Widget',
    'BuildContext',
    'State',
    'StatefulWidget',
    'StatelessWidget',
    'Future',
    'async',
    'await',
    'return',
    'if',
    'else',
    'for',
    'in',
    'true',
    'false',
    'null',
    'required',
    'super',
    'this',
    'new',
  };

  TextSpan _highlightDart(String source) {
    final spans = <TextSpan>[];
    int lastEnd = 0;

    for (final match in _tokenRegex.allMatches(source)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(text: source.substring(lastEnd, match.start)));
      }
      final token = match.group(0)!;
      Color color;
      if (token.startsWith('//')) {
        color = const Color(0xFF64748B);
      } else if (token.startsWith("'") || token.startsWith('"')) {
        color = const Color(0xFF86EFAC);
      } else if (_keywords.contains(token)) {
        color = const Color(0xFFC084FC);
      } else if (RegExp(r'^\d').hasMatch(token)) {
        color = const Color(0xFFFBBF24);
      } else {
        color = const Color(0xFF38BDF8);
      }
      spans.add(TextSpan(text: token, style: TextStyle(color: color)));
      lastEnd = match.end;
    }

    if (lastEnd < source.length) {
      spans.add(TextSpan(text: source.substring(lastEnd)));
    }

    return TextSpan(children: spans);
  }
}

