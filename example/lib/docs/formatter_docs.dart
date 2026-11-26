import '../widgets/code_preview_dialog.dart';

/// Dokumentasi halaman Currency Input Formatter.
const currencyFormatterDoc = ComponentDoc(
  title: 'CurrencyInputFormatter',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'TextInputFormatter untuk memformat input nominal mata uang secara real-time saat mengetik (pemisah ribuan, simbol mata uang, dan desimal), serta dapat di-parse kembali ke angka.',
  keyParameters: [
    ParamDoc(
      name: 'type',
      type: 'AppCurrencyType',
      description: 'Jenis mata uang, misal AppCurrencyType.rupiah atau dollar.',
    ),
    ParamDoc(
      name: 'decimalDigits',
      type: 'int',
      description: 'Jumlah digit desimal otomatis (default 0 untuk Rupiah).',
    ),
    ParamDoc(
      name: 'showSymbol',
      type: 'bool',
      description: 'Menampilkan simbol mata uang (Rp, \$) di depan angka.',
    ),
    ParamDoc(
      name: 'symbolSeparator',
      type: 'String',
      description: 'Pemisah antara simbol dan nominal (default spasi).',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Input Rupiah',
      description:
          'Pasang CurrencyInputFormatter dengan AppCurrencyType.rupiah pada TextField agar pemisah ribuan otomatis muncul saat pengguna mengetik.',
      code: '''final controller = TextEditingController();

TextField(
  controller: controller,
  keyboardType: TextInputType.number,
  inputFormatters: [
    CurrencyInputFormatter(
      type: AppCurrencyType.rupiah,
      showSymbol: true,
    ),
  ],
  decoration: const InputDecoration(
    hintText: 'Ketik nominal rupiah...',
  ),
)''',
    ),
    CodeExampleItem(
      label: '2. Input Dollar & Parse Nilai',
      description:
          'Aktifkan 2 digit desimal untuk Dollar, lalu ambil kembali angka aslinya dengan extension .toCurrencyFraction().',
      code: '''TextField(
  controller: dollarController,
  keyboardType: TextInputType.number,
  inputFormatters: [
    CurrencyInputFormatter(
      type: AppCurrencyType.dollar,
      decimalDigits: 2,
      showSymbol: true,
      symbolSeparator: '',
    ),
  ],
)

// Mengambil nilai angka asli (double/num?):
final num? value = dollarController.text.toCurrencyFraction(
  AppCurrencyType.dollar,
);''',
    ),
  ],
);

/// Dokumentasi halaman Generic Formatters.
const genericFormattersDoc = ComponentDoc(
  title: 'Generic Input Formatters',
  importStatement:
      "import 'package:material_ui/material_ui.dart';\nimport 'package:ui_component_flutter/ui_component_flutter.dart';",
  summary:
      'Kumpulan TextInputFormatter siap pakai untuk kapitalisasi otomatis, menolak spasi, masking pola bebas (#), dan validasi format tanggal kedaluwarsa kartu (MM/YY).',
  examples: [
    CodeExampleItem(
      label: '1. Upper & LowerCase',
      description:
          'Memaksa seluruh input pengguna menjadi huruf kapital atau huruf kecil secara otomatis.',
      code: '''TextField(
  inputFormatters: [UpperCaseTextFormatter()],
)

TextField(
  inputFormatters: [LowerCaseTextFormatter()],
)''',
    ),
    CodeExampleItem(
      label: '2. NoSpaceFormatter',
      description:
          'Mencegah karakter spasi masuk pada field email, username, atau kode unik.',
      code: '''TextField(
  keyboardType: TextInputType.emailAddress,
  inputFormatters: [NoSpaceFormatter()],
)''',
    ),
    CodeExampleItem(
      label: '3. Masking (NPWP / HP / Kartu)',
      description:
          'Gunakan MaskInputFormatter dengan karakter # sebagai placeholder digit sesuai pola yang diinginkan.',
      code: '''// NPWP
TextField(
  keyboardType: TextInputType.number,
  inputFormatters: [MaskInputFormatter(mask: '##.###.###.#-###.###')],
)

// Nomor HP
TextField(
  keyboardType: TextInputType.phone,
  inputFormatters: [MaskInputFormatter(mask: '####-####-####-####')],
)

// Nomor Kartu Kredit
TextField(
  keyboardType: TextInputType.number,
  inputFormatters: [MaskInputFormatter(mask: '#### #### #### ####')],
)''',
    ),
    CodeExampleItem(
      label: '4. CardExpiryFormatter',
      description:
          'Memformat input menjadi MM/YY dan otomatis menjaga bulan valid (01–12).',
      code: '''TextField(
  keyboardType: TextInputType.number,
  inputFormatters: [CardExpiryFormatter()],
  decoration: const InputDecoration(hintText: 'MM/YY'),
)''',
    ),
  ],
);

