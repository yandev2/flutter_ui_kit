import '../widgets/code_preview_dialog.dart';

/// Dokumentasi AppImage.
const appImageDoc = ComponentDoc(
  title: 'AppImage',
  summary:
      'Komponen gambar jaringan berbasis CachedNetworkImage dengan placeholder Skeletonizer otomatis, fallback error bertema, serta dukungan ukuran dan borderRadius.',
  keyParameters: [
    ParamDoc(
      name: 'imageUrl',
      type: 'String?',
      description: 'URL gambar online. Jika null/kosong otomatis tampilkan error placeholder.',
    ),
    ParamDoc(
      name: 'width / height',
      type: 'double?',
      description: 'Ukuran lebar/tinggi gambar dan placeholder skeleton.',
    ),
    ParamDoc(
      name: 'borderRadius',
      type: 'BorderRadius?',
      description: 'Sudut membulat melalui ClipRRect.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Gambar Online & Radius',
      description:
          'Menampilkan gambar online dengan cache otomatis, loading skeleton, dan sudut membulat.',
      code: '''AppImage(
  imageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
  width: double.infinity,
  height: sizeHeight(180),
  borderRadius: BorderRadius.circular(AppRadius.lg),
)''',
    ),
    CodeExampleItem(
      label: '2. Error Fallback Custom',
      description:
          'Jika URL kosong atau gagal dimuat, AppImage menampilkan kotak fallback dengan warna dan ukuran ikon yang dapat dikustomisasi.',
      code: '''AppImage(
  imageUrl: null,
  width: size(100),
  height: size(100),
  borderRadius: BorderRadius.circular(AppRadius.md),
  errorBackgroundColor: context.uiTheme.primary.withValues(alpha: 0.1),
  errorIconColor: context.uiTheme.primary,
  errorIconSize: size(32),
)''',
    ),
  ],
);

/// Dokumentasi AppCheckbox.
const checkboxDoc = ComponentDoc(
  title: 'AppCheckbox',
  summary:
      'Komponen checkbox bertema dengan varian solid & outline, dukungan tristate (centang / strip / kosong), serta judul & deskripsi opsional.',
  keyParameters: [
    ParamDoc(
      name: 'value / tristate',
      type: 'bool? / bool',
      description: 'Status centang; aktifkan tristate: true untuk mendukung nilai null.',
    ),
    ParamDoc(
      name: 'variant',
      type: 'AppCheckboxVariant',
      description: 'AppCheckboxVariant.solid (default) atau outline.',
    ),
    ParamDoc(
      name: 'title / description',
      type: 'String?',
      description: 'Label judul dan deskripsi opsional di sebelah checkbox.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Solid & Outline',
      description:
          'Gunakan varian solid atau outline sesuai kontras desain halaman Anda.',
      code: '''AppCheckbox(
  value: isChecked,
  variant: AppCheckboxVariant.solid,
  title: 'Saya menyetujui syarat & ketentuan',
  description: 'Data Anda akan diproses secara aman.',
  onChanged: (val) => setState(() => isChecked = val ?? false),
)

AppCheckbox(
  value: isOutlineChecked,
  variant: AppCheckboxVariant.outline,
  title: 'Kirim ringkasan mingguan',
  onChanged: (val) => setState(() => isOutlineChecked = val ?? false),
)''',
    ),
    CodeExampleItem(
      label: '2. Tristate & Disabled',
      description:
          'Mode tristate berguna untuk checkbox "Pilih Semua" (kosong, sebagian/null, atau semua/true).',
      code: '''AppCheckbox(
  value: tristateValue, // false -> true -> null
  tristate: true,
  title: 'Pilih Semua Item',
  onChanged: (val) => setState(() => tristateValue = val),
)''',
    ),
  ],
);

/// Dokumentasi AppDivider.
const dividerDoc = ComponentDoc(
  title: 'AppDivider',
  summary:
      'Garis pemisah bertema dengan gaya solid atau dashed serta label teks opsional di kiri, tengah, atau kanan.',
  examples: [
    CodeExampleItem(
      label: '1. Solid, Dashed & Label',
      description:
          'Cocok untuk memisahkan form atau bagian login ("atau masuk dengan").',
      code: '''const AppDivider()

const AppDivider(
  variant: AppDividerVariant.dashed,
  dashWidth: 8,
  dashSpace: 5,
)

const AppDivider(
  label: 'atau masuk dengan',
  labelPosition: AppDividerLabelPosition.center,
)''',
    ),
  ],
);

/// Dokumentasi AppCard.
const cardDoc = ComponentDoc(
  title: 'AppCard',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Kontainer kartu bertema dengan varian outlined, elevated, dan filled, dukungan onTap ripple, skeleton loading, serta preset AppCard.stat untuk KPI dashboard.',
  examples: [
    CodeExampleItem(
      label: '1. Variants (Outlined/Elevated/Filled)',
      description:
          'Pilih gaya kartu sesuai hirarki visual konten.',
      code: '''AppCard(
  variant: AppCardVariant.outlined,
  onTap: () {},
  child: const Text('Kartu Outlined dengan efek ripple'),
)

AppCard(
  variant: AppCardVariant.elevated,
  child: const Text('Kartu Elevated dengan bayangan lembut'),
)''',
    ),
    CodeExampleItem(
      label: '2. Stat / KPI Card',
      description:
          'Gunakan AppCard.stat(...) untuk menampilkan metrik dashboard beserta ikon dan badge tren.',
      code: '''AppCard.stat(
  title: 'Total Pendapatan',
  value: 'Rp 48,5 Jt',
  subtitle: 'vs bulan lalu',
  trend: '+12.4%',
  isTrendPositive: true,
  icon: HeroIcons.banknotes,
  isLoading: isLoading,
)''',
    ),
  ],
);

/// Dokumentasi AppBadge, AppCountBadge & AppChip.
const badgeAndChipDoc = ComponentDoc(
  title: 'AppBadge, CountBadge & AppChip',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Komponen label status (AppBadge), penghitung notifikasi di sudut ikon/avatar (AppCountBadge), dan chip filter interaktif (AppChip).',
  examples: [
    CodeExampleItem(
      label: '1. Status Badge',
      description:
          'Gunakan tone (primary, success, warning, danger, info, neutral) dengan gaya smooth, solid, atau outline.',
      code: '''const Wrap(
  spacing: 8,
  children: [
    AppBadge(label: 'Lunas', tone: AppBadgeTone.success, showDot: true),
    AppBadge(label: 'Menunggu', tone: AppBadgeTone.warning),
    AppBadge(label: 'Ditolak', tone: AppBadgeTone.danger, variant: AppBadgeVariant.solid),
    AppBadge(label: 'Draft', tone: AppBadgeTone.neutral, variant: AppBadgeVariant.outline),
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Count Badge & Chip',
      description:
          'Tempelkan AppCountBadge pada ikon notifikasi dan gunakan AppChip untuk kategori/filter.',
      code: '''AppCountBadge(
  count: 12,
  child: HeroIcon(HeroIcons.bell, size: size(26)),
)

AppChip(
  label: 'Flutter',
  selected: isSelected,
  onSelected: (val) => setState(() => isSelected = val),
)''',
    ),
  ],
);

/// Dokumentasi AppAvatar & AppAvatarGroup.
const avatarDoc = ComponentDoc(
  title: 'AppAvatar & AppAvatarGroup',
  summary:
      'Avatar user dengan foto URL/lokal, fallback inisial otomatis dari nama, dot status online/offline, dan tumpukan avatar tim (AppAvatarGroup).',
  examples: [
    CodeExampleItem(
      label: '1. Avatar Foto, Inisial & Status',
      description:
          'Jika imageUrl null/gagal, AppAvatar otomatis menampilkan inisial dari properti name.',
      code: '''const AppAvatar(
  imageUrl: 'https://i.pravatar.cc/150?img=3',
  name: 'Ryan Pratama',
  showStatus: true,
  isOnline: true,
)

const AppAvatar(
  name: 'Andi Wijaya',
  shape: AppAvatarShape.rounded,
)''',
    ),
    CodeExampleItem(
      label: '2. Avatar Group',
      description:
          'Menampilkan tumpukan avatar anggota dengan badge +N jika melebihi maxVisible.',
      code: '''const AppAvatarGroup(
  maxVisible: 3,
  items: [
    AppAvatarItem(name: 'Ryan Pratama', imageUrl: 'https://i.pravatar.cc/150?img=3'),
    AppAvatarItem(name: 'Siti Aminah'),
    AppAvatarItem(name: 'Budi Santoso'),
    AppAvatarItem(name: 'Dewi Lestari'),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppBottomSheet.
const bottomSheetDoc = ComponentDoc(
  title: 'AppBottomSheet',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Modal Bottom Sheet bertema dengan drag handle, header judul + tombol tutup, aman terhadap keyboard, serta preset showActions dan confirm.',
  examples: [
    CodeExampleItem(
      label: '1. Custom Content Sheet',
      description:
          'Gunakan AppBottomSheet.show(...) untuk menampilkan form filter atau konten bebas.',
      code: '''AppBottomSheet.show(
  context,
  title: 'Filter Transaksi',
  subtitle: 'Pilih rentang status yang ingin ditampilkan',
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text('Konten filter Anda di sini...'),
      SizedBox(height: AppSpacing.md),
      AppButton(
        text: 'Terapkan',
        isMax: true,
        onPressed: () => Navigator.pop(context),
      ),
    ],
  ),
);''',
    ),
    CodeExampleItem(
      label: '2. Action Sheet & Confirm',
      description:
          'Gunakan showActions untuk daftar opsi menu cepat atau confirm untuk konfirmasi aksi berbahaya.',
      code: '''AppBottomSheet.showActions(
  context,
  title: 'Opsi Dokumen',
  items: [
    AppBottomSheetAction(
      label: 'Bagikan',
      icon: HeroIcons.share,
      onTap: () {},
    ),
    AppBottomSheetAction(
      label: 'Hapus Dokumen',
      icon: HeroIcons.trash,
      isDestructive: true,
      onTap: () {},
    ),
  ],
);

AppBottomSheet.confirm(
  context,
  variant: AppDialogVariant.error,
  title: 'Hapus Item?',
  description: 'Tindakan ini tidak dapat dibatalkan.',
  confirmText: 'Hapus',
  onConfirm: () {},
);''',
    ),
  ],
);

/// Dokumentasi AppEmptyState & AppErrorState.
const stateViewDoc = ComponentDoc(
  title: 'AppEmptyState & AppErrorState',
  summary:
      'Komponen placeholder standar untuk kondisi data kosong maupun gagal memuat data lengkap dengan tombol aksi atau coba lagi.',
  examples: [
    CodeExampleItem(
      label: '1. Empty State',
      description:
          'Gunakan saat daftar masih kosong atau pencarian tidak menemukan hasil.',
      code: '''AppEmptyState(
  title: 'Belum Ada Transaksi',
  description: 'Transaksi yang Anda buat akan muncul di halaman ini.',
  actionText: 'Buat Transaksi',
  onAction: () {},
)''',
    ),
    CodeExampleItem(
      label: '2. Error State',
      description:
          'Gunakan saat permintaan API gagal dan sediakan callback onRetry.',
      code: '''AppErrorState(
  title: 'Gagal Memuat Data',
  description: 'Periksa koneksi internet Anda lalu coba beberapa saat lagi.',
  retryText: 'Muat Ulang',
  onRetry: () {},
)''',
    ),
  ],
);

/// Dokumentasi AppAlert.
const alertDoc = ComponentDoc(
  title: 'AppAlert',
  summary:
      'Kotak pesan/banner inline yang menempel permanen di halaman atau form dengan varian info, success, warning, error serta gaya smooth, outline, dan solid.',
  examples: [
    CodeExampleItem(
      label: '1. Variants & Styles',
      description:
          'Pilih variant semantik dan style (smooth, outline, solid) beserta tombol aksi opsional.',
      code: '''AppAlert(
  variant: AppAlertVariant.info,
  style: AppAlertStyle.smooth,
  title: 'Verifikasi Email Diperlukan',
  description: 'Cek kotak masuk Anda untuk mengaktifkan fitur penarikan.',
  actionLabel: 'Kirim Ulang',
  onAction: () {},
)

const AppAlert(
  variant: AppAlertVariant.warning,
  style: AppAlertStyle.outline,
  title: 'Masa Aktif Hampir Habis',
  description: 'Langganan Anda berakhir dalam 3 hari.',
)''',
    ),
  ],
);

/// Dokumentasi AppAccordion & AppAccordionGroup.
const accordionDoc = ComponentDoc(
  title: 'AppAccordion & AccordionGroup',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Panel akordeon bertema dengan animasi expand/collapse halus serta AppAccordionGroup untuk FAQ (satu panel terbuka sekaligus atau banyak).',
  examples: [
    CodeExampleItem(
      label: '1. Single Accordion',
      description:
          'Gunakan AppAccordion untuk rincian informasi atau pengaturan yang bisa dibuka-tutup.',
      code: '''const AppAccordion(
  title: 'Rincian Biaya Admin',
  subtitle: 'Total biaya Rp 2.500',
  leadingIcon: HeroIcons.receiptPercent,
  initiallyExpanded: true,
  child: Text('Biaya layanan platform sudah termasuk PPN 11%.'),
)''',
    ),
    CodeExampleItem(
      label: '2. Accordion Group (FAQ)',
      description:
          'Set allowMultiple: false agar saat satu pertanyaan dibuka, pertanyaan lain otomatis tertutup.',
      code: '''const AppAccordionGroup(
  allowMultiple: false,
  initialExpandedIndex: 0,
  items: [
    AppAccordionItem(
      title: 'Bagaimana cara mengubah tema?',
      child: Text('Override UIComponentTheme melalui AppTheme.lightThemeFor(context).'),
    ),
    AppAccordionItem(
      title: 'Apakah mendukung Flutter Web?',
      child: Text('Ya, seluruh komponen menggunakan AppScaleInit dengan pembatas skala web.'),
    ),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppLoadingOverlay.
const loadingOverlayDoc = ComponentDoc(
  title: 'AppLoadingOverlay',
  summary:
      'Overlay loading untuk memblokir interaksi sementara selama proses async berjalan, baik secara deklaratif (widget wrapper) maupun imperatif (.show/.hide).',
  examples: [
    CodeExampleItem(
      label: '1. Wrapper Deklaratif',
      description:
          'Bungkus body halaman dengan AppLoadingOverlay dan ubah state isLoading saat proses berjalan.',
      code: '''AppLoadingOverlay(
  isLoading: isSubmitting,
  useBlur: true,
  message: 'Menyimpan data...',
  child: YourPageContent(),
)''',
    ),
    CodeExampleItem(
      label: '2. Imperatif (.show / .hide)',
      description:
          'Gunakan AppLoadingOverlay.show(context) dan AppLoadingOverlay.hide(context) di dalam fungsi async.',
      code: '''AppLoadingOverlay.show(context, message: 'Memproses...');
await Future.delayed(const Duration(seconds: 2));
if (context.mounted) AppLoadingOverlay.hide(context);''',
    ),
  ],
);

/// Dokumentasi AppDateRangePicker.
const dateRangePickerDoc = ComponentDoc(
  title: 'AppDateRangePicker',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Pemilih rentang tanggal (DateTimeRange) bergaya popup kalender dengan highlight rentang hari serta preset cepat (Hari Ini, 7 Hari, 30 Hari, Bulan Ini).',
  examples: [
    CodeExampleItem(
      label: '1. Date Range Picker',
      description:
          'Simpan rentang tanggal pada DateTimeRange? dan perbarui lewat onChanged.',
      code: '''DateTimeRange? selectedRange;

AppDateRangePicker(
  title: 'Periode Laporan',
  hint: 'Pilih rentang tanggal',
  prefixIcon: HeroIcons.calendarDays,
  value: selectedRange,
  onChanged: (range) => setState(() => selectedRange = range),
)''',
    ),
  ],
);

/// Dokumentasi AppSearchBar.
const searchBarDoc = ComponentDoc(
  title: 'AppSearchBar',
  summary:
      'Kolom pencarian standalone dengan debounce otomatis, tombol clear cepat, trailing actions opsional, dan indikator loading.',
  examples: [
    CodeExampleItem(
      label: '1. Search Bar dengan Debounce',
      description:
          'Gunakan onDebouncedChanged agar pemanggilan API pencarian hanya berjalan setelah pengguna berhenti mengetik (default 350ms).',
      code: '''AppSearchBar(
  hint: 'Cari produk atau transaksi...',
  isLoading: isSearching,
  onDebouncedChanged: (query) {
    // Panggil API pencarian di sini
  },
  onClear: () {
    // Reset daftar hasil
  },
)''',
    ),
  ],
);

/// Dokumentasi AppQuantityStepper.
const quantityStepperDoc = ComponentDoc(
  title: 'AppQuantityStepper',
  summary:
      'Komponen counter jumlah (- [nilai] +) dengan batas min/max, ukuran small/medium/large, dan label judul/deskripsi opsional.',
  examples: [
    CodeExampleItem(
      label: '1. Stepper & Label Baris',
      description:
          'Tombol minus otomatis nonaktif saat mencapai min dan tombol plus nonaktif saat mencapai max.',
      code: '''AppQuantityStepper(
  title: 'Jumlah Tiket',
  description: 'Maksimal 5 tiket per transaksi',
  value: qty,
  min: 1,
  max: 5,
  onChanged: (val) => setState(() => qty = val),
)''',
    ),
  ],
);

/// Dokumentasi AppDataTable.
const dataTableDoc = ComponentDoc(
  title: 'AppDataTable<T>',
  summary:
      'Tabel data generik bertema dengan sorting kolom, seleksi baris via AppCheckbox, baris belang (striped), scroll horizontal/vertikal, state kosong, dan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'columns',
      type: 'List<AppTableColumn<T>>',
      description: 'Definisi header kolom, flex/width, sorting, dan cellBuilder.',
    ),
    ParamDoc(
      name: 'rows',
      type: 'List<T>',
      description: 'Data baris bertipe generik T.',
    ),
    ParamDoc(
      name: 'onSort',
      type: 'Function(int, bool)?',
      description: 'Callback ketika header kolom yang sortable diklik.',
    ),
    ParamDoc(
      name: 'selectable',
      type: 'bool',
      description: 'Menampilkan kolom checkbox di kiri untuk seleksi baris & select all.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Table + Sort + Select',
      description:
          'Definisikan AppTableColumn<T> untuk tiap kolom dan kelola sorting maupun baris terpilih pada State.',
      code: '''AppDataTable<UserRow>(
  columns: [
    AppTableColumn(
      label: 'Nama',
      flex: 2,
      sortable: true,
      cellBuilder: (context, row, _) => Text(row.name),
    ),
    AppTableColumn(
      label: 'Status',
      cellBuilder: (context, row, _) => AppBadge(
        label: row.status,
        tone: row.active ? AppBadgeTone.success : AppBadgeTone.neutral,
      ),
    ),
  ],
  rows: users,
  selectable: true,
  striped: true,
  isRowSelected: (row) => selectedIds.contains(row.id),
  onRowSelectChanged: (row, selected) {
    setState(() {
      selected ? selectedIds.add(row.id) : selectedIds.remove(row.id);
    });
  },
  sortColumnIndex: sortIndex,
  sortAscending: sortAsc,
  onSort: (colIndex, asc) => _sortUsers(colIndex, asc),
)''',
    ),
  ],
);

