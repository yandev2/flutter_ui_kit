import 'package:example/app_button_demo_page.dart';
import 'package:example/app_detail_appbar_demo_page.dart';
import 'package:example/main.dart';
import 'package:example/widgets/code_preview_dialog.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';

Widget _wrapWithApp(Widget child) {
  return AppScaleInit(
    config: AppScaleConfig.adaptive(designSize: const Size(375, 812)),
    builder: (context, _) => MaterialApp(
      theme: AppTheme.lightThemeFor(context),
      home: child,
    ),
  );
}

void main() {
  testWidgets('Home page opens Setup Awal & Theme code dialog', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final codeBtn = find.byType(DemoCodeActionButton);
    expect(codeBtn, findsOneWidget);

    await tester.tap(codeBtn);
    await tester.pumpAndSettle();

    expect(find.byType(CodePreviewDialog), findsOneWidget);
    expect(find.text('Setup Awal & Theme'), findsOneWidget);
    expect(find.text('Salin Kode'), findsOneWidget);
  });

  testWidgets('Section Kode button opens targeted example and copies to clipboard',
      (tester) async {
    String? copiedText;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        final args = call.arguments as Map<dynamic, dynamic>;
        copiedText = args['text'] as String?;
      }
      return null;
    });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    await tester.pumpWidget(_wrapWithApp(const AppButtonDemoPage()));
    await tester.pumpAndSettle();

    // Scroll until "2. Shapes" header is visible, then tap its "Kode" button
    await tester.scrollUntilVisible(find.text('2. Shapes'), 200);
    await tester.pumpAndSettle();

    final shapesHeader = find.ancestor(
      of: find.text('2. Shapes'),
      matching: find.byType(DemoSectionHeader),
    );
    final shapesKodeBtn = find.descendant(
      of: shapesHeader,
      matching: find.text('Kode'),
    );
    expect(shapesKodeBtn, findsOneWidget);
    await tester.tap(shapesKodeBtn);
    await tester.pumpAndSettle();

    expect(find.byType(CodePreviewDialog), findsOneWidget);
    expect(find.text('AppButton'), findsOneWidget);

    // Selected chip should correspond to Shapes & Sizes description
    expect(
      find.textContaining('Kombinasikan AppButtonShape'),
      findsOneWidget,
    );

    // Tap Salin Kode
    await tester.tap(find.text('Salin Kode'));
    await tester.pump();

    expect(copiedText, isNotNull);
    expect(copiedText, contains('AppButtonShape.pill'));
    expect(find.text('Tersalin!'), findsWidgets);
    expect(find.text('Kode disalin ke clipboard'), findsOneWidget);

    // Switch tab to 1. Variants (tap inside dialog)
    final variantsChip = find.descendant(
      of: find.byType(CodePreviewDialog),
      matching: find.text('1. Variants'),
    );
    await tester.ensureVisible(variantsChip);
    await tester.tap(variantsChip);
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Tujuh varian tampilan tombol'),
      findsOneWidget,
    );

    // Expand key parameters
    final paramHeader = find.textContaining('Parameter Utama');
    await tester.ensureVisible(paramHeader);
    await tester.tap(paramHeader);
    await tester.pumpAndSettle();
    expect(find.textContaining('AppButtonVariant'), findsOneWidget);

    // Advance timer so pending 2s copy feedback timer finishes cleanly
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets(
      'AppDetailAppbarDemoPage exposes action button to open CodePreviewDialog',
      (tester) async {
    await tester.pumpWidget(_wrapWithApp(const AppDetailAppbarDemoPage()));
    await tester.pumpAndSettle();

    final actionBtn = find.byType(DemoCodeActionButton);
    expect(actionBtn, findsOneWidget);

    await tester.tap(actionBtn);
    await tester.pumpAndSettle();

    expect(find.byType(CodePreviewDialog), findsOneWidget);
    expect(find.text('AppDetailAppbar'), findsOneWidget);
  });
}

