import '../widgets/code_preview_dialog.dart';

/// Dokumentasi AppButton.
const buttonDoc = ComponentDoc(
  title: 'AppButton',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Tombol serbaguna dengan 7 varian visual, 3 bentuk (rounded, pill, square), 3 ukuran, penempatan ikon fleksibel, state loading, tombol ikon saja, serta mode full-width.',
  keyParameters: [
    ParamDoc(
      name: 'variant',
      type: 'AppButtonVariant',
      description: 'solid, outline, dashed, smooth, gradient, raised, atau text.',
    ),
    ParamDoc(
      name: 'shape / size',
      type: 'AppButtonShape / AppButtonSize',
      description: 'Bentuk (rounded, pill, square) dan ukuran (small, medium, large).',
    ),
    ParamDoc(
      name: 'isLoading / isMax',
      type: 'bool',
      description: 'Menampilkan spinner loading atau melebarkan tombol penuh.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Variants',
      description:
          'Tujuh varian tampilan tombol yang otomatis mengikuti palet warna UIComponentTheme.',
      code: '''Wrap(
  spacing: AppSpacing.md,
  runSpacing: AppSpacing.md,
  children: [
    AppButton(text: 'Solid', onPressed: () {}, variant: AppButtonVariant.solid),
    AppButton(text: 'Outline', onPressed: () {}, variant: AppButtonVariant.outline),
    AppButton(text: 'Dashed', onPressed: () {}, variant: AppButtonVariant.dashed),
    AppButton(text: 'Smooth', onPressed: () {}, variant: AppButtonVariant.smooth),
    AppButton(text: 'Gradient', onPressed: () {}, variant: AppButtonVariant.gradient),
    AppButton(text: 'Raised', onPressed: () {}, variant: AppButtonVariant.raised),
    AppButton(text: 'Text', onPressed: () {}, variant: AppButtonVariant.text),
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Shapes & Sizes',
      description:
          'Kombinasikan AppButtonShape (rounded, pill, square) dengan AppButtonSize (small, medium, large).',
      code: '''AppButton(
  text: 'Pill Button',
  shape: AppButtonShape.pill,
  size: AppButtonSize.large,
  onPressed: () {},
)

AppButton(
  text: 'Small Rounded',
  shape: AppButtonShape.rounded,
  size: AppButtonSize.small,
  onPressed: () {},
)''',
    ),
    CodeExampleItem(
      label: '3. Icon & Icon-Only',
      description:
          'Atur posisi ikon (left, right, top) atau gunakan factory AppButton.icon untuk tombol ikon saja.',
      code: '''AppButton(
  text: 'Right Icon',
  icon: Icons.arrow_forward,
  iconPosition: IconPosition.right,
  onPressed: () {},
)

AppButton.icon(
  icon: Icons.delete,
  shape: AppButtonShape.square,
  variant: AppButtonVariant.outline,
  color: context.uiTheme.danger,
  onPressed: () {},
)''',
    ),
    CodeExampleItem(
      label: '4. Loading, Color & Full Width',
      description:
          'Gunakan isLoading: true saat request berjalan, custom gradientColors, atau isMax: true untuk tombol selebar container.',
      code: '''AppButton(
  text: 'Submit Data',
  isLoading: true,
  isMax: true,
  onPressed: () {},
)

AppButton(
  text: 'Custom Gradient',
  gradientColors: const [Colors.orange, Colors.deepOrange],
  onPressed: () {},
)''',
    ),
  ],
);

/// Dokumentasi AppDialog & AppImageViewerDialog.
const dialogDoc = ComponentDoc(
  title: 'AppDialog & Image Viewer',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Dialog modal bertema (info, success, warning, error) dengan dukungan custom content widget, gambar header, serta AppImageViewerDialog untuk preview gambar layar penuh.',
  keyParameters: [
    ParamDoc(
      name: 'variant',
      type: 'AppDialogVariant',
      description: 'Menentukan ikon dan warna tombol utama (info, success, warning, error).',
    ),
    ParamDoc(
      name: 'textLeft / textRight',
      type: 'String?',
      description: 'Label tombol kiri (opsional) dan tombol kanan.',
    ),
    ParamDoc(
      name: 'content / imageUrl',
      type: 'Widget? / String?',
      description: 'Widget tambahan (rating, form, dll.) atau gambar header dialog.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Variants Standar',
      description:
          'Panggil AppDialog.show(...) atau showAppDialog(...) dengan varian info, success, warning, atau error.',
      code: '''AppDialog.show(
  context,
  title: 'Transaksi Berhasil',
  description: 'Pembayaran sebesar Rp 150.000 telah diterima.',
  variant: AppDialogVariant.success,
  textLeft: 'Kembali',
  textRight: 'Lihat Resi',
  onRight: () {
    Navigator.of(context).pop();
  },
);''',
    ),
    CodeExampleItem(
      label: '2. Custom Content & Image',
      description:
          'Tambahkan widget custom (seperti rating bintang) atau imageUrl pada dialog promo/konfirmasi.',
      code: '''AppDialog.show(
  context,
  title: 'Promo Spesial!',
  description: 'Dapatkan diskon 50% untuk transaksi pertama Anda.',
  imageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  imageHeight: 180,
  imageFit: BoxFit.cover,
  textRight: 'Klaim Sekarang',
  onRight: () => Navigator.of(context).pop(),
);''',
    ),
    CodeExampleItem(
      label: '3. Fullscreen Image Viewer',
      description:
          'Gunakan AppImageViewerDialog.showOnline untuk membuka foto dengan fitur zoom/pan fullscreen.',
      code: '''AppImageViewerDialog.showOnline(
  context,
  imageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
);''',
    ),
  ],
);

/// Dokumentasi AppSnackbar.
const snackbarDoc = ComponentDoc(
  title: 'AppSnackbar',
  summary:
      'Notifikasi snackbar floating dengan preset success, error, info, warning, dukungan tombol aksi (UNDO), posisi atas/bawah, offset custom, serta ukuran teks custom.',
  keyParameters: [
    ParamDoc(
      name: 'positionTop',
      type: 'bool',
      description: 'Tampilkan snackbar di bagian atas layar (default false/bawah).',
    ),
    ParamDoc(
      name: 'offset',
      type: 'double?',
      description: 'Jarak margin dari tepi atas/bawah layar.',
    ),
    ParamDoc(
      name: 'actionLabel / onAction',
      type: 'String? / VoidCallback?',
      description: 'Tombol aksi cepat di sebelah kanan snackbar.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Preset Variants',
      description:
          'Gunakan helper statis AppSnackbar.success, error, info, atau warning.',
      code: '''AppSnackbar.success(
  context,
  title: 'Success!',
  subtitle: 'Your data has been saved successfully.',
);

AppSnackbar.error(
  context,
  title: 'Error!',
  subtitle: 'Failed to connect to the server.',
);''',
    ),
    CodeExampleItem(
      label: '2. Action, Posisi & Offset',
      description:
          'Atur snackbar di atas layar (positionTop: true), jarak offset, tombol aksi, serta ukuran font titleSize/subtitleSize.',
      code: '''AppSnackbar.show(
  context,
  title: 'Item Deleted',
  type: AppSnackbarType.normal,
  actionLabel: 'UNDO',
  onAction: () {},
);

AppSnackbar.info(
  context,
  title: 'Custom Top Offset',
  subtitle: 'Positioned below app bar area (offset: 80).',
  positionTop: true,
  offset: 80,
);''',
    ),
  ],
);

/// Dokumentasi AppBottomNavigation.
const bottomNavigationDoc = ComponentDoc(
  title: 'AppBottomNavigation',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Bottom navigation bar animatif dengan beberapa varian indikator (indicator, dot, pill, dll.) dan daftar item berbasis AppBottomNavItem.',
  examples: [
    CodeExampleItem(
      label: '1. Bottom Navigation Bar',
      description:
          'Pasang pada Scaffold.bottomNavigationBar dengan daftar AppBottomNavItem dan kelola currentIndex di State.',
      code: '''final navItems = [
  AppBottomNavItem(label: 'Home', icon: HeroIcons.home),
  AppBottomNavItem(label: 'Explore', icon: HeroIcons.magnifyingGlass),
  AppBottomNavItem(label: 'Saved', icon: HeroIcons.bookmark),
  AppBottomNavItem(label: 'Profile', icon: HeroIcons.user),
];

Scaffold(
  bottomNavigationBar: AppBottomNavigation(
    currentIndex: currentIndex,
    onTap: (index) => setState(() => currentIndex = index),
    items: navItems,
    variant: AppBottomNavigationVariant.indicator,
    selectedItemColor: context.uiTheme.primary,
    unselectedItemColor: context.uiTheme.disabledColor,
    backgroundColor: context.uiTheme.cardColor,
  ),
)''',
    ),
  ],
);

/// Dokumentasi AppSegmentedSwitch.
const segmentedSwitchDoc = ComponentDoc(
  title: 'AppSegmentedSwitch<T>',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Kontrol segmen generik bertipe <T> (String, bool, int, enum) dengan animasi sliding halus, dukungan ikon per opsi, tinggi custom, dan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'options',
      type: 'Map<T, String>',
      description: 'Pasangan nilai key bertipe T dan label teks yang tampil.',
    ),
    ParamDoc(
      name: 'icons',
      type: 'Map<T, HeroIcons>?',
      description: 'Peta ikon opsional untuk tiap opsi.',
    ),
    ParamDoc(
      name: 'height / isLoading',
      type: 'double? / bool',
      description: 'Mengatur tinggi compact (misal 32) dan mode skeleton.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Dengan Icons (String)',
      description:
          'Menggunakan Map<String, String> untuk pilihan dan Map<String, HeroIcons> untuk ikon tab.',
      code: '''AppSegmentedSwitch<String>(
  options: const {
    'Option 1': 'Daily',
    'Option 2': 'Weekly',
    'Option 3': 'Monthly',
  },
  icons: const {
    'Option 1': HeroIcons.calendar,
    'Option 2': HeroIcons.calendarDays,
    'Option 3': HeroIcons.calendarDateRange,
  },
  selectedValue: selectedPeriod,
  isLoading: isLoading,
  onChanged: (val) => setState(() => selectedPeriod = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Boolean / Custom Style',
      description:
          'Bisa memakai tipe bool atau int dengan warna activeColor, borderRadius, dan tinggi compact custom.',
      code: '''AppSegmentedSwitch<bool>(
  options: const {true: 'Yes, I agree', false: 'No, thanks'},
  selectedValue: selectedBool,
  activeColor: context.uiTheme.success,
  backgroundColor: context.uiTheme.surface,
  onChanged: (val) => setState(() => selectedBool = val),
)

// Tinggi compact (cocok disematkan di AppMainAppbar)
AppSegmentedSwitch<String>(
  options: const {'A': 'Tab A', 'B': 'Tab B', 'C': 'Tab C'},
  selectedValue: selectedTab,
  height: 32,
  onChanged: (val) => setState(() => selectedTab = val),
)''',
    ),
  ],
);

/// Dokumentasi AppDashboardAppbar.
const dashboardAppbarDoc = ComponentDoc(
  title: 'AppDashboardAppbar',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'SliverAppBar khusus halaman dashboard dengan avatar user, sapaan & sub-judul, tombol toggle tema terang/gelap, trailing widget, dan dukungan skeleton loading.',
  examples: [
    CodeExampleItem(
      label: '1. Dashboard SliverAppBar',
      description:
          'Letakkan di dalam CustomScrollView.slivers bersama konten SliverList di bawahnya.',
      code: '''CustomScrollView(
  slivers: [
    AppDashboardAppbar(
      title: 'Halo, Ryan!',
      subtitle: 'Selamat datang kembali di Dashboard',
      avatarSize: 56,
      titleSize: 18,
      subtitleSize: 13,
      isLoading: isLoading,
      isDarkMode: isDark,
      onThemeToggle: () => setState(() => isDark = !isDark),
      trailingWidget: HeroIcon(
        HeroIcons.bell,
        color: context.uiTheme.primary,
        size: size(24),
      ),
    ),
    // ... SliverList konten dashboard
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppMainAppbar.
const mainAppbarDoc = ComponentDoc(
  title: 'AppMainAppbar',
  importStatement:
      "import 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'SliverAppBar serbaguna untuk halaman utama/daftar dengan efek lengkung bawah, mendukung mode Search Bar atau mode Tab Filter (AppSegmentedSwitch), serta opsi pinned & floating.',
  keyParameters: [
    ParamDoc(
      name: 'pinned / floating',
      type: 'bool',
      description: 'Mengontrol perilaku SliverAppBar saat halaman di-scroll.',
    ),
    ParamDoc(
      name: 'onSearch / onReset',
      type: 'ValueChanged<String>? / VoidCallback?',
      description: 'Mengaktifkan kolom pencarian di dalam AppMainAppbar.',
    ),
    ParamDoc(
      name: 'tabFilter',
      type: 'Widget?',
      description: 'Menampilkan widget filter (misal AppSegmentedSwitch) di header.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Mode Pencarian (Search)',
      description:
          'Menampilkan input pencarian langsung di sliver header dengan callback onSearch dan onReset.',
      code: '''CustomScrollView(
  slivers: [
    AppMainAppbar(
      title: 'Komponen UI',
      pinned: true,
      floating: false,
      appBarHeight: 76,
      searchHint: 'Cari komponen...',
      onBack: () => Navigator.pop(context),
      onSearch: (val) => setState(() => searchQuery = val),
      onReset: () => setState(() => searchQuery = ''),
    ),
    // ... SliverList hasil pencarian
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Mode Tab Filter',
      description:
          'Ganti kolom pencarian dengan tabFilter menggunakan AppSegmentedSwitch untuk memfilter daftar laporan/transaksi.',
      code: '''AppMainAppbar(
  title: 'Laporan',
  pinned: true,
  tabFilterHeight: 48,
  onBack: () => Navigator.pop(context),
  tabFilter: AppSegmentedSwitch<String>(
    options: const {'daily': 'Harian', 'weekly': 'Mingguan', 'monthly': 'Bulanan'},
    selectedValue: selectedPeriod,
    onChanged: (val) => setState(() => selectedPeriod = val),
    height: 32,
  ),
)''',
    ),
  ],
);

/// Dokumentasi AppDetailAppbar.
const detailAppbarDoc = ComponentDoc(
  title: 'AppDetailAppbar',
  summary:
      'SliverAppBar khusus halaman detail yang menampilkan tombol kembali opsional dan efek lengkung kartu di bagian bawah.',
  examples: [
    CodeExampleItem(
      label: '1. Detail SliverAppBar',
      description:
          'Gunakan langsung di dalam CustomScrollView.slivers. Warna judul dan background dapat dikustomisasi.',
      code: '''Scaffold(
  backgroundColor: context.uiTheme.background,
  body: CustomScrollView(
    slivers: [
      const AppDetailAppbar(
        title: 'Detail Pembayaran',
        isBack: true,
        titleColor: Colors.amber,
      ),
      SliverPadding(
        padding: EdgeInsets.all(AppSpacing.md),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Card(
              child: ListTile(title: Text('Konten Detail \${index + 1}')),
            ),
            childCount: 10,
          ),
        ),
      ),
    ],
  ),
)''',
    ),
  ],
);

/// Dokumentasi AppTimeline.
const timelineDoc = ComponentDoc(
  title: 'AppTimeline',
  summary:
      'Komponen timeline/stepper untuk melacak progres atau riwayat status secara vertikal maupun horizontal, dengan animasi glow highlight dan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'direction',
      type: 'Axis',
      description: 'Axis.vertical (default) atau Axis.horizontal.',
    ),
    ParamDoc(
      name: 'nodes',
      type: 'List<AppTimelineNode>',
      description: 'Daftar node dengan status completed, active, inactive, atau disabled.',
    ),
    ParamDoc(
      name: 'isHighlighted',
      type: 'bool (di Node)',
      description: 'Memberi efek glow pulse & highlight kartu pada node aktif.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Vertical & Horizontal',
      description:
          'Susun node dengan TimelineStatus serta widget content tambahan seperti AppButton di node aktif.',
      code: '''AppTimeline(
  direction: Axis.vertical, // atau Axis.horizontal
  isLoading: isLoading,
  indicatorSize: size(28),
  activeColor: context.uiTheme.primary,
  inactiveColor: context.uiTheme.hintColor,
  highlightGlowColor: context.uiTheme.success,
  nodes: [
    const AppTimelineNode(
      title: 'Pesanan Dibuat',
      subtitle: '12 Agt 2026, 10:00 WIB',
      status: TimelineStatus.completed,
    ),
    AppTimelineNode(
      title: 'Pesanan Diproses',
      subtitle: 'Sedang dikemas',
      status: TimelineStatus.active,
      isHighlighted: true,
      content: AppButton(
        text: 'Lacak Lokasi',
        size: AppButtonSize.small,
        onPressed: () {},
      ),
    ),
    const AppTimelineNode(
      title: 'Dalam Pengiriman',
      status: TimelineStatus.inactive,
    ),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppProgressBar.
const progressBarDoc = ComponentDoc(
  title: 'AppProgressBar',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Batang progres animatif dengan judul, sub-judul, ikon HeroIcons opsional, warna custom, dan skeleton loading.',
  examples: [
    CodeExampleItem(
      label: '1. Progress Bar Lengkap',
      description:
          'Nilai progress antara 0.0 hingga 1.0 bertransisi mulus secara otomatis ketika state berubah.',
      code: '''AppProgressBar(
  progress: 0.75,
  title: 'Mengunggah Dokumen',
  subtitle: '75%',
  titleSize: 18,
  subtitleSize: 12,
  icon: HeroIcons.documentArrowUp,
  color: context.uiTheme.primary,
  isLoading: isLoading,
)

// Varian minimal tanpa judul & ikon
AppProgressBar(progress: 0.75, isLoading: isLoading)''',
    ),
  ],
);

/// Dokumentasi AppProgressCircle.
const progressCircleDoc = ComponentDoc(
  title: 'AppProgressCircle',
  summary:
      'Indikator progres melingkar dengan arc solid atau gradient sweep, dot thumb di ujung arc, teks tengah (label, value, title, description), animasi entrance, dan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'progress',
      type: 'double',
      description: 'Nilai progres 0.0 sampai 1.0.',
    ),
    ParamDoc(
      name: 'gradientColors / color',
      type: 'List<Color>? / Color?',
      description: 'Pakai gradientColors untuk gradasi atau color untuk warna solid.',
    ),
    ParamDoc(
      name: 'diameter / strokeWidth',
      type: 'double?',
      description: 'Ukuran diameter lingkaran (default 160) dan ketebalan garis (default 12).',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Gradient Arc',
      description:
          'Berikan minimal 2 warna pada gradientColors untuk menghasilkan arc gradasi dengan thumb otomatis.',
      code: '''AppProgressCircle(
  progress: 0.5,
  label: 'Label',
  title: 'Your Score',
  description: 'as on 15 April 2025 6:18 pm',
  gradientColors: const [
    Color(0xFF10B981),
    Color(0xFF8B5CF6),
  ],
  isLoading: isLoading,
)''',
    ),
    CodeExampleItem(
      label: '2. Solid Color & Custom Size',
      description:
          'Gunakan color untuk warna solid atau atur diameter, valueSize, strokeWidth, dan warna label.',
      code: '''AppProgressCircle(
  progress: 0.65,
  label: 'Storage',
  title: 'Used Space',
  description: '65 GB of 100 GB',
  color: context.uiTheme.warning,
  diameter: 140,
  valueSize: 32,
  strokeWidth: 12,
  isLoading: isLoading,
)''',
    ),
  ],
);

