import '../widgets/code_preview_dialog.dart';

/// Dokumentasi AppTextField, AppPasswordField, dan AppCurrencyField.
const textFieldDoc = ComponentDoc(
  title: 'AppTextField, Password & Currency',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Komponen input teks modern yang sudah terintegrasi dengan label, hint, errorText, helperText, prefixIcon HeroIcons, autofillHints, textInputAction, serta varian khusus password dan mata uang.',
  keyParameters: [
    ParamDoc(
      name: 'title / hint',
      type: 'String?',
      description: 'Label di atas field dan teks placeholder di dalam field.',
    ),
    ParamDoc(
      name: 'initialValue',
      type: 'String?',
      description: 'Nilai awal teks saat controller eksternal tidak dipakai.',
    ),
    ParamDoc(
      name: 'errorText / helperText',
      type: 'String?',
      description: 'Menampilkan pesan error atau petunjuk di bawah field.',
    ),
    ParamDoc(
      name: 'inputFormatters',
      type: 'List<TextInputFormatter>?',
      description: 'Tambahkan NoSpaceFormatter, MaskInputFormatter, dll.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Basic & Initial Value',
      description:
          'Field teks standar dengan prefix icon, autofillHints, textInputAction, dan nilai awal opsional.',
      code: '''AppTextField(
  title: 'Username',
  hint: 'Masukkan username',
  prefixIcon: HeroIcons.user,
  initialValue: 'johndoe',
  autofillHints: const [AutofillHints.username],
  textInputAction: TextInputAction.next,
  onChanged: (val) {},
)''',
    ),
    CodeExampleItem(
      label: '2. Error & Helper State',
      description:
          'Menampilkan pesan validasi errorText atau catatan helperText dengan dukungan formatter.',
      code: '''// Error state + NoSpaceFormatter
AppTextField(
  title: 'Email Address',
  hint: 'johndoe@example.com',
  prefixIcon: HeroIcons.envelope,
  errorText: 'Format email tidak valid',
  keyboardType: TextInputType.emailAddress,
  inputFormatters: [NoSpaceFormatter()],
)

// Helper text + MaskInputFormatter
AppTextField(
  title: 'Nomor Telepon',
  hint: '0812-3456-7890',
  prefixIcon: HeroIcons.phone,
  helperText: 'Nomor telepon akan digunakan untuk OTP',
  keyboardType: TextInputType.phone,
  inputFormatters: [MaskInputFormatter(mask: '####-####-####-####')],
)''',
    ),
    CodeExampleItem(
      label: '3. Password & Currency Field',
      description:
          'AppPasswordField memiliki toggle lihat password & indikator kekuatan password bawaan. AppCurrencyField otomatis memformat nominal Rupiah.',
      code: '''AppPasswordField(
  title: 'Password Baru',
  hint: 'Minimal 8 karakter',
  onChanged: (val) {},
)

AppCurrencyField(
  title: 'Nominal Transfer',
  hint: '0',
  onChanged: (val) {
    // Contoh output: 'Rp 10.000'
  },
)''',
    ),
    CodeExampleItem(
      label: '4. Multiline Field',
      description:
          'Gunakan maxLines > 1 untuk input catatan atau alamat yang lebih tinggi.',
      code: '''AppTextField(
  title: 'Catatan',
  hint: 'Tulis catatan...',
  prefixIcon: HeroIcons.chatBubbleLeftRight,
  maxLines: 3,
)''',
    ),
  ],
);

/// Dokumentasi AppOtpForm.
const otpFormDoc = ComponentDoc(
  title: 'AppOtpForm',
  summary:
      'Form verifikasi kode OTP multi-digit dengan animasi fokus otomatis, tombol verifikasi opsional, tautan kirim ulang, dan dukungan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'codeLength',
      type: 'int',
      description: 'Jumlah digit kotak OTP (misal 4 atau 6).',
    ),
    ParamDoc(
      name: 'onChanged / onCompleted',
      type: 'ValueChanged<String>?',
      description: 'Callback saat kode berubah atau seluruh digit terisi.',
    ),
    ParamDoc(
      name: 'onVerify',
      type: 'VoidCallback?',
      description: 'Jika diisi beserta buttonText, tombol verifikasi tampil.',
    ),
    ParamDoc(
      name: 'isLoading',
      type: 'bool',
      description: 'Menampilkan efek Skeletonizer saat proses verifikasi.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. OTP 4 Digit + Tombol',
      description:
          'Form OTP lengkap dengan tombol verifikasi, aksi kirim ulang kode, dan state loading.',
      code: '''AppOtpForm(
  title: 'Verifikasi OTP',
  description: 'Masukkan 4 digit kode OTP yang telah dikirimkan',
  codeLength: 4,
  buttonText: 'Verifikasi',
  footerText: 'Belum menerima kode? ',
  footerActionText: 'Kirim Ulang',
  isLoading: isLoading,
  onChanged: (value) => setState(() => otpCode = value),
  onCompleted: (value) {},
  onVerify: () {
    // Proses verifikasi OTP
  },
  onFooterActionTap: () {
    // Kirim ulang OTP
  },
)''',
    ),
    CodeExampleItem(
      label: '2. OTP 6 Digit Auto-Submit',
      description:
          'Tanpa buttonText/onVerify, pengguna cukup mengisi 6 digit dan onCompleted langsung terpanggil.',
      code: '''AppOtpForm(
  title: 'OTP 6 Digit',
  description: 'Contoh OTP dengan 6 digit tanpa tombol',
  codeLength: 6,
  onCompleted: (value) {
    // Langsung proses kode OTP
  },
)''',
    ),
  ],
);

/// Dokumentasi AppDropdown, AppSelectionTile, AppSelectionPill, AppRadio.
const dropdownAndSelectionDoc = ComponentDoc(
  title: 'AppDropdown & Selection',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Kumpulan komponen seleksi: AppDropdown (single & multi-select dengan bottom sheet/modal), AppSelectionTile, AppSelectionPill, dan AppRadio.',
  keyParameters: [
    ParamDoc(
      name: 'items',
      type: 'List<T>',
      description: 'Daftar item pilihan pada AppDropdown.',
    ),
    ParamDoc(
      name: 'isMultiSelect',
      type: 'bool',
      description: 'Aktifkan mode pilih banyak dengan selectedValues & onMultiChanged.',
    ),
    ParamDoc(
      name: 'readOnly',
      type: 'bool',
      description: 'Mengunci dropdown agar nilai tidak bisa diubah.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Single & Multi Dropdown',
      description:
          'Gunakan value + onChanged untuk pilihan tunggal, atau isMultiSelect: true dengan selectedValues + onMultiChanged untuk pilihan ganda.',
      code: '''// Single Select
AppDropdown(
  title: 'Pilih Framework',
  hint: 'Pilih satu',
  prefixIcon: HeroIcons.codeBracket,
  items: const ['Flutter', 'React Native', 'Kotlin'],
  value: singleValue,
  onChanged: (val) => setState(() => singleValue = val),
)

// Multi Select
AppDropdown(
  title: 'Pilih Skill',
  hint: 'Pilih beberapa',
  isMultiSelect: true,
  prefixIcon: HeroIcons.briefcase,
  items: const ['Flutter', 'Dart', 'Go'],
  selectedValues: multiValues,
  onMultiChanged: (val) => setState(() => multiValues = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Selection Tile & Pill',
      description:
          'AppSelectionTile cocok untuk kartu persetujuan/opsi dengan deskripsi, sedangkan AppSelectionPill untuk tag filter.',
      code: '''AppSelectionTile(
  control: Checkbox(
    value: isAgreed,
    onChanged: (_) {},
  ),
  title: 'Setuju Syarat & Ketentuan',
  description: 'Baca secara detail sebelum menyetujui perjanjian',
  isSelected: isAgreed,
  onChanged: (val) => setState(() => isAgreed = val),
)

AppSelectionPill(
  text: 'Label Filter',
  control: const SizedBox.shrink(),
  isSelected: isPillSelected,
  onChanged: (val) => setState(() => isPillSelected = val),
)''',
    ),
    CodeExampleItem(
      label: '3. AppRadio',
      description:
          'Pilihan radio bertema dengan dukungan deskripsi serta varian outline atau AppRadioVariant.solid.',
      code: '''AppRadio<String>(
  value: 'option_1',
  groupValue: radioValue,
  title: 'Opsi Pertama',
  onChanged: (val) {
    if (val != null) setState(() => radioValue = val);
  },
)

AppRadio<String>(
  value: 'option_2',
  groupValue: radioValue,
  variant: AppRadioVariant.solid,
  title: 'Opsi Kedua (Solid)',
  description: 'Menggunakan varian solid',
  onChanged: (val) {
    if (val != null) setState(() => radioValue = val);
  },
)''',
    ),
  ],
);

/// Dokumentasi AppSwitchButton.
const switchButtonDoc = ComponentDoc(
  title: 'AppSwitchButton',
  summary:
      'Komponen toggle switch dengan judul, deskripsi, posisi kontrol (start/end), ikon leading, warna aktif custom, serta state disabled/error.',
  keyParameters: [
    ParamDoc(
      name: 'value / onChanged',
      type: 'bool / ValueChanged<bool>?',
      description: 'Status switch dan callback saat pengguna men-toggle.',
    ),
    ParamDoc(
      name: 'controlPosition',
      type: 'AppSwitchControlPosition',
      description: 'Letak switch di akhir (default) atau awal baris (start).',
    ),
    ParamDoc(
      name: 'enabled / errorText',
      type: 'bool / String?',
      description: 'Menonaktifkan interaksi dan menampilkan pesan error.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Basic & Title/Desc',
      description:
          'Switch sederhana atau dilengkapi judul dan deskripsi pengaturan.',
      code: '''AppSwitchButton(
  value: isEnabled,
  title: 'Enable Notifications',
  description: 'Receive daily updates and alerts directly to your device.',
  onChanged: (val) => setState(() => isEnabled = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Posisi, Icon & Disabled',
      description:
          'Ubah posisi switch ke awal dengan controlPosition: start, tambah leading icon, atau tampilkan errorText saat disabled.',
      code: '''AppSwitchButton(
  value: isBluetoothOn,
  title: 'Bluetooth',
  description: 'Allow app to connect to nearby devices.',
  activeColor: context.uiTheme.success,
  controlPosition: AppSwitchControlPosition.start,
  leading: Icon(Icons.bluetooth),
  onChanged: (val) => setState(() => isBluetoothOn = val),
)

const AppSwitchButton(
  value: false,
  title: 'Location Services',
  description: 'GPS is currently disabled.',
  enabled: false,
  errorText: 'Please turn on GPS in settings.',
  onChanged: null,
)''',
    ),
  ],
);

/// Dokumentasi AppDatePicker.
const datePickerDoc = ComponentDoc(
  title: 'AppDatePicker',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Pemilih tanggal berbentuk field yang membuka dialog kalender interaktif, mendukung batasan minDate/maxDate, mode readOnly, dan skeleton loading.',
  keyParameters: [
    ParamDoc(
      name: 'value / onChanged',
      type: 'DateTime? / ValueChanged<DateTime?>',
      description: 'Tanggal terpilih dan callback saat tombol Pilih ditekan.',
    ),
    ParamDoc(
      name: 'minDate / maxDate',
      type: 'DateTime?',
      description: 'Membatasi rentang tanggal yang boleh dipilih.',
    ),
    ParamDoc(
      name: 'isLoading / readOnly',
      type: 'bool',
      description: 'Menampilkan skeleton shimmer atau mengunci input.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Basic & Title',
      description:
          'Menampilkan pemilih tanggal dengan judul dan prefix icon kalender.',
      code: '''AppDatePicker(
  title: 'Tanggal Lahir',
  hint: 'Pilih tanggal lahir Anda',
  prefixIcon: HeroIcons.calendarDays,
  value: selectedDate,
  onChanged: (val) => setState(() => selectedDate = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Min/Max, ReadOnly & Loading',
      description:
          'Batasi pilihan hanya 7 hari ke depan dengan minDate dan maxDate, atau aktifkan readOnly/isLoading.',
      code: '''AppDatePicker(
  title: 'Tanggal Booking',
  hint: 'Pilih tanggal (7 hari ke depan)',
  minDate: DateTime.now(),
  maxDate: DateTime.now().add(const Duration(days: 7)),
  value: bookingDate,
  onChanged: (val) => setState(() => bookingDate = val),
)

AppDatePicker(
  title: 'Tanggal Keberangkatan',
  isLoading: true,
  onChanged: (_) {},
)''',
    ),
  ],
);

/// Dokumentasi AppMonthPicker.
const monthPickerDoc = ComponentDoc(
  title: 'AppMonthPicker',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Pemilih bulan (1–12) menggunakan scroll wheel 3D yang ringan dan responsif, lengkap dengan dukungan skeleton loading.',
  examples: [
    CodeExampleItem(
      label: '1. Month Picker',
      description:
          'Nilai value bertipe int? (1 untuk Januari hingga 12 untuk Desember).',
      code: '''AppMonthPicker(
  title: 'Bulan Kedatangan',
  hint: 'Pilih bulan',
  prefixIcon: HeroIcons.calendar,
  value: selectedMonth,
  onChanged: (val) => setState(() => selectedMonth = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Loading State',
      description:
          'Tampilkan efek skeleton saat data periode bulan sedang dimuat dari API.',
      code: '''AppMonthPicker(
  title: 'Bulan Sinkronisasi',
  hint: 'Sedang memuat data...',
  isLoading: true,
  value: selectedMonth,
  onChanged: (val) => setState(() => selectedMonth = val),
)''',
    ),
  ],
);

/// Dokumentasi AppYearPicker.
const yearPickerDoc = ComponentDoc(
  title: 'AppYearPicker',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Pemilih tahun dengan efek scroll wheel 3D, mendukung judul, prefix icon, readOnly, dan status skeleton loading.',
  examples: [
    CodeExampleItem(
      label: '1. Year Picker',
      description:
          'Simpan tahun terpilih dalam variabel int? dan perbarui lewat onChanged.',
      code: '''AppYearPicker(
  title: 'Tahun Kendaraan',
  hint: 'Pilih tahun perakitan kendaraan',
  prefixIcon: HeroIcons.truck,
  value: selectedYear,
  onChanged: (val) => setState(() => selectedYear = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Loading State',
      description: 'Aktifkan isLoading: true untuk menampilkan skeleton loading.',
      code: '''AppYearPicker(
  title: 'Tahun Lulus',
  hint: 'Sedang memuat data...',
  isLoading: true,
  value: selectedYear,
  onChanged: (val) => setState(() => selectedYear = val),
)''',
    ),
  ],
);

/// Dokumentasi AppTimePicker.
const timePickerDoc = ComponentDoc(
  title: 'AppTimePicker',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Pemilih waktu (jam, menit, detik) menggunakan dialog scroll wheel dengan tipe data AppTimeData.',
  examples: [
    CodeExampleItem(
      label: '1. Time Picker',
      description:
          'Simpan nilai waktu terpilih pada variabel bertipe AppTimeData?.',
      code: '''AppTimeData? selectedTime;

AppTimePicker(
  title: 'Waktu Kedatangan',
  hint: 'Kapan Anda tiba?',
  prefixIcon: HeroIcons.clock,
  value: selectedTime,
  onChanged: (val) => setState(() => selectedTime = val),
)''',
    ),
    CodeExampleItem(
      label: '2. Loading State',
      description: 'Gunakan isLoading: true saat jadwal masih dimuat.',
      code: '''AppTimePicker(
  title: 'Waktu Sinkronisasi',
  hint: 'Sedang memuat data...',
  isLoading: true,
  value: selectedTime,
  onChanged: (val) => setState(() => selectedTime = val),
)''',
    ),
  ],
);

/// Dokumentasi AppImageUpload.
const imageUploadDoc = ComponentDoc(
  title: 'AppImageUpload',
  summary:
      'Komponen upload gambar dengan dropzone dotted border, preview gambar lokal atau initialImageUrl dari server, serta pilihan sumber Kamera dan/atau Galeri.',
  keyParameters: [
    ParamDoc(
      name: 'localImagePath',
      type: 'String?',
      description:
          'Path gambar lokal baru yang dipilih user (dari onImageSelected).',
    ),
    ParamDoc(
      name: 'initialImageUrl',
      type: 'String?',
      description:
          'URL foto existing dari server (hanya untuk preview awal).',
    ),
    ParamDoc(
      name: 'sourceCamera / sourceGallery',
      type: 'bool',
      description: 'Aktifkan salah satu atau keduanya untuk dialog pilih sumber.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Update Foto (URL + Lokal)',
      description:
          'Menampilkan initialImageUrl saat belum ada foto baru, lalu mengganti preview dengan localImagePath setelah user memilih gambar.',
      code: '''AppImageUpload(
  title: 'Update Profile Picture',
  subtitle: 'PNG, JPG, or JPEG (Max 5MB)',
  initialImageUrl: 'https://i.pravatar.cc/300',
  localImagePath: profileLocalPath,
  onImageSelected: (path) {
    setState(() => profileLocalPath = path);
  },
  onCancel: () {
    setState(() => profileLocalPath = null);
  },
)''',
    ),
    CodeExampleItem(
      label: '2. Kamera Saja',
      description:
          'Set sourceGallery: false agar tombol langsung membuka kamera tanpa modal pilihan sumber.',
      code: '''AppImageUpload(
  title: 'Upload Document (Camera Only)',
  subtitle: 'Take a clear photo of your ID card',
  sourceGallery: false,
  primaryButtonText: 'Open Camera',
  onImageSelected: (path) {
    // Simpan path hasil foto kamera
  },
)''',
    ),
  ],
);

/// Dokumentasi AppFileUpload.
const fileUploadDoc = ComponentDoc(
  title: 'AppFileUpload',
  importStatement:
      "import 'package:heroicons/heroicons.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Komponen upload dokumen dengan dua tampilan: AppFileUploadType.card (dropzone besar) dan AppFileUploadType.textField (ringkas seperti form input), memakai file_picker terbaru.',
  keyParameters: [
    ParamDoc(
      name: 'type',
      type: 'AppFileUploadType',
      description: 'Pilih AppFileUploadType.card atau AppFileUploadType.textField.',
    ),
    ParamDoc(
      name: 'allowedExtensions',
      type: 'List<String>?',
      description: "Filter ekstensi file tanpa titik, misal ['pdf', 'docx'].",
    ),
    ParamDoc(
      name: 'localFilePath / initialFileUrl',
      type: 'String?',
      description: 'Path file lokal baru atau URL file yang sudah ada di server.',
    ),
    ParamDoc(
      name: 'readOnly',
      type: 'bool',
      description: 'Mengunci file upload agar tidak bisa diubah atau dihapus.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Varian TextField',
      description:
          'Cocok untuk form panjang yang butuh tampilan ringkas dengan nama file dan tombol hapus (cancel) otomatis.',
      code: '''AppFileUpload(
  type: AppFileUploadType.textField,
  title: 'Upload Dokumen / Surat',
  hint: 'Pilih atau upload file dokumen...',
  subtitle: 'Format yang didukung: PDF, DOCX (Maks 10MB)',
  localFilePath: docPath,
  allowedExtensions: const ['pdf', 'docx'],
  onFileSelected: (path) => setState(() => docPath = path),
  onCancel: () => setState(() => docPath = null),
)''',
    ),
    CodeExampleItem(
      label: '2. Existing URL & ReadOnly',
      description:
          'Tampilkan dokumen yang sudah ada di server lewat initialFileUrl atau kunci tampilan dengan readOnly: true.',
      code: '''AppFileUpload(
  type: AppFileUploadType.textField,
  title: 'Lampiran Kontrak',
  initialFileUrl: existingFileUrl,
  allowedExtensions: const ['pdf'],
  onFileSelected: (path) => setState(() => existingFileUrl = path),
  onCancel: () => setState(() => existingFileUrl = null),
)

const AppFileUpload(
  type: AppFileUploadType.textField,
  title: 'Dokumen Terkunci',
  readOnly: true,
  initialFileUrl: 'https://example.com/berkas-final.pdf',
  prefixIcon: HeroIcons.lockClosed,
)''',
    ),
    CodeExampleItem(
      label: '3. Varian Card (Dropzone)',
      description:
          'Tampilan card dotted-border besar dengan tombol Pick File dan Cancel di bagian bawah.',
      code: '''AppFileUpload(
  type: AppFileUploadType.card,
  title: 'Upload Document',
  subtitle: 'Select PDF or DOCX only',
  allowedExtensions: const ['pdf', 'docx'],
  localFilePath: selectedPdfPath,
  onFileSelected: (path) => setState(() => selectedPdfPath = path),
  onCancel: () => setState(() => selectedPdfPath = null),
)''',
    ),
  ],
);

