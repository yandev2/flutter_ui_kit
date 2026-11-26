import '../widgets/code_preview_dialog.dart';

/// Dokumentasi setup awal aplikasi (`AppScaleInit` & `AppTheme`).
const appSetupDoc = ComponentDoc(
  title: 'Setup Awal & Theme',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Setiap aplikasi yang memakai ui_component_flutter wajib membungkus MaterialApp dengan AppScaleInit agar fungsi skala responsif size() dan sizeHeight() berjalan normal di mobile maupun web.',
  keyParameters: [
    ParamDoc(
      name: 'config',
      type: 'AppScaleConfig',
      description:
          'Konfigurasi skala responsif. Gunakan AppScaleConfig.adaptive() agar web tidak membesar berlebihan.',
    ),
    ParamDoc(
      name: 'theme / darkTheme',
      type: 'ThemeData',
      description:
          'Gunakan AppTheme.lightThemeFor(context) dan darkThemeFor(context) di dalam builder AppScaleInit.',
    ),
    ParamDoc(
      name: 'extensions',
      type: 'List<ThemeExtension>',
      description:
          'Gunakan AppTheme.defaultUIComponentThemeLight.copyWith(...) untuk override warna brand aplikasi.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Setup Standar',
      description:
          'Konfigurasi dasar AppScaleInit dengan preset adaptive serta Light & Dark theme bawaan.',
      code: '''import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaleInit(
      config: AppScaleConfig.adaptive(
        designSize: const Size(375, 812),
      ),
      builder: (context, child) {
        return MaterialApp(
          title: 'My App',
          theme: AppTheme.lightThemeFor(context),
          darkTheme: AppTheme.darkThemeFor(context),
          themeMode: ThemeMode.system,
          home: const MyHomePage(),
        );
      },
    );
  }
}''',
    ),
    CodeExampleItem(
      label: '2. Custom Brand Theme',
      description:
          'Override warna primary, success, atau warna semantik lainnya via UIComponentTheme copyWith.',
      code: '''MaterialApp(
  theme: AppTheme.lightThemeFor(context).copyWith(
    extensions: <ThemeExtension<dynamic>>[
      AppTheme.defaultUIComponentThemeLight.copyWith(
        primary: Colors.indigo,
        success: Colors.teal,
      ),
    ],
  ),
  darkTheme: AppTheme.darkThemeFor(context),
  home: const MyHomePage(),
)''',
    ),
  ],
);

/// Dokumentasi halaman Typography.
const typographyDoc = ComponentDoc(
  title: 'Typography & TextTheme',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Sistem tipografi Material 3 yang otomatis terskala oleh AppScaleInit. Bisa diakses melalui Theme.of(context).textTheme atau extension context.textTheme.',
  keyParameters: [
    ParamDoc(
      name: 'displayLarge..Small',
      type: 'TextStyle?',
      description: 'Untuk judul hero atau angka metrik berukuran sangat besar.',
    ),
    ParamDoc(
      name: 'headline / title',
      type: 'TextStyle?',
      description: 'Untuk header halaman, judul section, dan judul kartu.',
    ),
    ParamDoc(
      name: 'body / label',
      type: 'TextStyle?',
      description: 'Untuk teks paragraf, caption, badge, dan label tombol.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Pakai TextTheme',
      description:
          'Akses style tipografi standar melalui Theme.of(context).textTheme atau context.textTheme lalu modifikasi warna dengan copyWith.',
      code: '''final textTheme = Theme.of(context).textTheme;

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Display Large', style: textTheme.displayLarge),
    Text('Headline Medium', style: textTheme.headlineMedium),
    Text(
      'Title Large',
      style: textTheme.titleLarge?.copyWith(
        color: context.uiTheme.primary,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      'Body Medium dengan warna hint',
      style: textTheme.bodyMedium?.copyWith(
        color: context.uiTheme.hintColor,
      ),
    ),
  ],
)''',
    ),
  ],
);

/// Dokumentasi halaman Animation Extension.
const animationDoc = ComponentDoc(
  title: 'AnimatedWidgetExtension',
  summary:
      'Extension .animated(...) untuk memberi animasi loop halus (float, shake, pulse, fade) pada widget apa pun tanpa membuat AnimationController manual.',
  keyParameters: [
    ParamDoc(
      name: 'variant',
      type: 'AppAnimationVariant',
      description:
          'Pilihan efek: floatVertical, floatHorizontal, shake, pulse, atau fade.',
    ),
    ParamDoc(
      name: 'intensity',
      type: 'double',
      description: 'Kekuatan amplitudo/skala animasi (default 1.0).',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Float & Shake',
      description:
          'Efek mengambang vertikal/horizontal atau getar (shake) untuk menarik perhatian pengguna.',
      code: '''Container(
  padding: EdgeInsets.all(AppSpacing.lg),
  decoration: BoxDecoration(
    color: context.uiTheme.primary,
    borderRadius: BorderRadius.circular(AppRadius.md),
  ),
  child: Text(
    'Float Vertical',
    style: context.textTheme.titleMedium?.copyWith(
      color: context.uiTheme.onPrimary,
    ),
  ),
).animated(
  variant: AppAnimationVariant.floatVertical,
  intensity: 0.8,
)

// Efek getar (misal untuk notifikasi error)
myWidget.animated(
  variant: AppAnimationVariant.shake,
  intensity: 1.0,
)''',
    ),
    CodeExampleItem(
      label: '2. Pulse & Fade',
      description:
          'Efek denyut (pulse) dan redup-muncul (fade) untuk indikator status aktif atau loading halus.',
      code: '''// Efek denyut
badgeWidget.animated(
  variant: AppAnimationVariant.pulse,
  intensity: 1.0,
)

// Efek fade berulang
statusWidget.animated(
  variant: AppAnimationVariant.fade,
  intensity: 1.0,
)''',
    ),
  ],
);

/// Dokumentasi halaman Date Extension.
const dateExtensionDoc = ComponentDoc(
  title: 'DateExtension',
  summary:
      'Extension untuk memformat DateTime ke String dengan preset AppDateTimeFormat, mengurai String kembali menjadi DateTime, serta memformat string ISO/Carbon dari API.',
  keyParameters: [
    ParamDoc(
      name: 'formatted(format)',
      type: 'String',
      description: 'Memformat DateTime sesuai preset AppDateTimeFormat.',
    ),
    ParamDoc(
      name: 'toDate(format)',
      type: 'DateTime?',
      description: 'Mengubah String tanggal terformat kembali ke DateTime.',
    ),
    ParamDoc(
      name: 'toFormattedDate(format)',
      type: 'String',
      description:
          'Langsung memformat string ISO / timestamp Carbon dari API menjadi tanggal siap tampil.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. DateTime ke String',
      description:
          'Format DateTime menggunakan berbagai preset AppDateTimeFormat seperti dmyNumeric, dmyShortMonth, dmyFullMonth, hingga timeHm.',
      code: '''final now = DateTime(2023, 8, 17, 10, 30);

final numeric = now.formatted(AppDateTimeFormat.dmyNumeric);     // 17/08/2023
final shortM  = now.formatted(AppDateTimeFormat.dmyShortMonth);  // 17 Agu 2023
final fullM   = now.formatted(AppDateTimeFormat.dmyFullMonth);   // 17 Agustus 2023
final dash    = now.formatted(AppDateTimeFormat.dmyDash);        // 17-08-2023
final monthYr = now.formatted(AppDateTimeFormat.monthYear);      // Agustus 2023
final time    = now.formatted(AppDateTimeFormat.timeHm);         // 10:30''',
    ),
    CodeExampleItem(
      label: '2. String ke DateTime',
      description:
          'Parse kembali string tanggal berformat bahasa Indonesia menjadi objek DateTime.',
      code: '''const input = '17 Agustus 2023';
final DateTime? parsed = input.toDate(AppDateTimeFormat.dmyFullMonth);''',
    ),
    CodeExampleItem(
      label: '3. String ISO / Carbon API',
      description:
          'Konversi langsung string ISO-8601 atau format Carbon Laravel (dengan mikrodetik) menjadi string tanggal siap tampil.',
      code: '''const isoString = '2023-08-17T10:30:00.000Z';
const carbonApi = '2020-12-07T14:00:00.000000Z';

final tgl1 = isoString.toFormattedDate(AppDateTimeFormat.dmyShortMonth);
final tgl2 = carbonApi.toFormattedDate(AppDateTimeFormat.dmyFullMonth);
final jam  = carbonApi.toFormattedDate(AppDateTimeFormat.timeHm);''',
    ),
  ],
);

/// Dokumentasi halaman Number Extension.
const numExtensionDoc = ComponentDoc(
  title: 'NumExtension',
  summary:
      'Extension pada num dan String untuk memformat persentase, pemisah ribuan, serta mengurai string persentase kembali ke nilai pecahan.',
  examples: [
    CodeExampleItem(
      label: '1. Format Persentase',
      description:
          'Mendukung angka pecahan (0.0–1.0), nilai persentase langsung (>1.0), koma desimal Indonesia, atau paksa sebagai pecahan dengan isFraction: true.',
      code: '''final double fraction = 0.556;
final double rawPercent = 75;

fraction.toPercent();                                  // 55.6%
fraction.toPercent(fractionDigits: 1, useComma: true); // 55,6%
rawPercent.toPercent();                                // 75%
1.5.toPercent(isFraction: true);                       // 150%''',
    ),
    CodeExampleItem(
      label: '2. Pemisah Ribuan',
      description:
          'Format angka besar dengan separator titik (default) atau karakter custom seperti koma.',
      code: '''const num total = 12500000;

total.toThousandFormat();               // 12.500.000
total.toThousandFormat(separator: ','); // 12,500,000''',
    ),
    CodeExampleItem(
      label: '3. Parse Persentase',
      description:
          'Mengubah teks persentase seperti "85.5%" kembali menjadi pecahan double (0.855).',
      code: '''const text = '85.5%';
final double? value = text.toPercentFraction(); // 0.855''',
    ),
  ],
);

/// Dokumentasi halaman Currency Extension.
const currencyExtensionDoc = ComponentDoc(
  title: 'CurrencyExtension',
  summary:
      'Extension lengkap untuk memformat angka ke Rupiah, Dollar, Euro, atau mata uang lain (termasuk mode compact seperti 25 Jt) serta reverse parse dari String ke angka.',
  examples: [
    CodeExampleItem(
      label: '1. Rupiah Standar',
      description:
          'Gunakan .toRupiah() pada tipe num. Mendukung angka desimal dan angka negatif secara otomatis.',
      code: '''15000.toRupiah();                   // Rp 15.000
15000.75.toRupiah(decimalDigits: 2); // Rp 15.000,75
(-5000).toRupiah();                // -Rp 5.000''',
    ),
    CodeExampleItem(
      label: '2. Mata Uang Lain',
      description:
          'Format cepat ke Dollar (.toDollar()) atau mata uang lain lewat .toCurrency(type: ...).',
      code: '''15000.75.toDollar(); // \$15,000.75

15000.75.toCurrency(
  type: AppCurrencyType.euro,
  decimalDigits: 2,
  symbolSeparator: ' ',
);''',
    ),
    CodeExampleItem(
      label: '3. Format Compact',
      description:
          'Menyingkat angka besar (jutaan/miliaran) agar muat pada kartu statistik atau chart.',
      code: '''25000000.toRupiah(compact: true); // Rp 25 Jt
25000000.toDollar(compact: true); // \$25M''',
    ),
    CodeExampleItem(
      label: '4. Reverse Parse',
      description:
          'Mengembalikan string mata uang berformat menjadi num/double menggunakan .toCurrencyFraction().',
      code: '''final rp = 'Rp 1.500.000,50'.toCurrencyFraction(AppCurrencyType.rupiah);
final usd = '\$1,500.50'.toCurrencyFraction(AppCurrencyType.dollar);''',
    ),
  ],
);

/// Dokumentasi halaman String Extension.
const stringExtensionDoc = ComponentDoc(
  title: 'StringExtension',
  summary:
      'Kumpulan helper pada String untuk parsing angka aman, konversi gaya huruf (camel/snake/kebab/title), pemotongan teks, hex ke Color, validasi input, dan format tanggal Carbon API.',
  examples: [
    CodeExampleItem(
      label: '1. Parser Angka',
      description:
          'Konversi string ke int secara aman tanpa melempar FormatException.',
      code: '''final a = '15'.toIntOrNull();              // 15
final b = 'abc'.toInt(defaultValue: 7);  // 7''',
    ),
    CodeExampleItem(
      label: '2. Ubah Case & Utility',
      description:
          'Ubah format penulisan string serta potong, bersihkan spasi ganda, atau balik karakter.',
      code: ''''hello'.capitalize();               // Hello
'hello world flutter'.toTitleCase(); // Hello World Flutter
'hello world'.toCamelCase();         // helloWorld
'HelloWorldFlutter'.toSnakeCase();   // hello_world_flutter
'HelloWorldFlutter'.toKebabCase();   // hello-world-flutter

'This is a very long text'.truncate(10);
'  hello   world  '.removeWhitespace();
'flutter'.reverse();''',
    ),
    CodeExampleItem(
      label: '3. Hex Color & Validator',
      description:
          'Konversi string hex ke Color dan validasi email, alfabet, URL, atau kekuatan password.',
      code: '''final Color? accent = '#FF5733'.toColor();

final validEmail = 'test@email.com'.isEmail;               // true
final onlyAlpha  = 'helloworld123'.isAlphabet;             // false
final validUrl   = 'https://flutter.dev'.isUrl;            // true
final strongPass = 'StrongP@ssw0rd'.isStrongPassword;      // true''',
    ),
    CodeExampleItem(
      label: '4. Carbon / API Date',
      description:
          'Helper cepat untuk memformat string tanggal ISO/Carbon dari backend tanpa parsing manual.',
      code: '''const carbonApi = '2020-12-07T14:00:00.000000Z';

carbonApi.toDateFullMonthId(); // 7 Desember 2020
carbonApi.toTimeHm();          // 14:00
carbonApi.toDateDmyDash();     // 07-12-2020''',
    ),
  ],
);

/// Dokumentasi halaman Widget Extension.
const widgetExtensionDoc = ComponentDoc(
  title: 'WidgetExtension',
  summary:
      'Modifier deklaratif berantai (chaining) untuk mengurangi nesting tree Widget yang dalam seperti Padding, Container, ClipRRect, Visibility, dan InkWell.',
  examples: [
    CodeExampleItem(
      label: '1. Padding, Background & Clip',
      description:
          'Susun alignment, padding, warna latar, dan sudut membulat secara berantai dan mudah dibaca.',
      code: '''Text(
  'Hello Flutter!',
  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
)
    .center()
    .paddingAll(20)
    .backgroundColor(context.uiTheme.primary)
    .clipRRect(radius: 12)''',
    ),
    CodeExampleItem(
      label: '2. Visibility & Size/Shape',
      description:
          'Atur visibilitas kondisional dan bentuk lingkaran/ukuran tetap langsung dari widget.',
      code: '''// Sembunyikan widget berdasarkan kondisi boolean
Container(color: Colors.green, width: 50, height: 50)
    .visible(false)

// Beri ukuran tetap dan potong oval
Container(color: Colors.purple)
    .sized(width: 80, height: 80)
    .clipOval()
    .center()''',
    ),
    CodeExampleItem(
      label: '3. Gesture (.onInkTap)',
      description:
          'Tambahkan efek ripple InkWell dengan radius sudut membulat dalam satu baris.',
      code: '''Text('Klik Saya!')
    .paddingAll(16)
    .backgroundColor(context.uiTheme.primary.withValues(alpha: 0.1))
    .clipRRect(radius: 8)
    .onInkTap(
      () {
        // aksi saat di-tap
      },
      borderRadius: 8,
    )''',
    ),
  ],
);

/// Dokumentasi halaman Glassy Extension.
const glassyExtensionDoc = ComponentDoc(
  title: 'GlassyExtension',
  summary:
      'Efek glassmorphism modern berbasis BackdropFilter dengan 4 preset siap pakai: smooth, frosted, dew, dan heavy.',
  keyParameters: [
    ParamDoc(
      name: 'variant',
      type: 'AppGlassyVariant',
      description:
          'Preset intensitas blur & tint: smooth, frosted (default), dew, atau heavy.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Preset Glassy',
      description:
          'Bungkus latar statis dengan RepaintBoundary saat memakai Stack + ListView agar animasi scroll tetap mulus tanpa flicker, lalu panggil .glassy(variant: ...) pada kartu konten.',
      code: '''Stack(
  children: [
    RepaintBoundary(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purpleAccent, Colors.deepOrangeAccent],
          ),
        ),
      ),
    ),
    Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      child: const Text(
        'Kartu Glassmorphism',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    ).glassy(variant: AppGlassyVariant.frosted),
  ],
)''',
    ),
  ],
);

