import '../widgets/code_preview_dialog.dart';

/// Dokumentasi AppLineChart.
const lineChartDoc = ComponentDoc(
  title: 'AppLineChart',
  summary:
      'Line & Area Chart multi-series berbasis Pure CustomPainter dengan kurva Bezier, area gradient, garis target putus-putus (dashed), legend interaktif, serta tooltip tap/drag/hover.',
  keyParameters: [
    ParamDoc(
      name: 'series',
      type: 'List<AppLineSeries>',
      description: 'Daftar seri garis beserta titik data AppChartPoint.',
    ),
    ParamDoc(
      name: 'curved / showArea',
      type: 'bool (di AppLineSeries)',
      description: 'Mengaktifkan kurva Bezier halus dan fill gradient di bawah garis.',
    ),
    ParamDoc(
      name: 'dashed',
      type: 'bool (di AppLineSeries)',
      description: 'Membuat garis putus-putus (misal untuk garis target).',
    ),
    ParamDoc(
      name: 'valueFormatter',
      type: 'String Function(double)?',
      description: 'Formatter custom untuk sumbu Y dan nilai tooltip.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Multi-Series & Area',
      description:
          'Menampilkan dua seri sekaligus (Pemasukan & Pengeluaran) dengan area gradient dan tooltip otomatis.',
      code: '''AppLineChart(
  isLoading: isLoading,
  valueFormatter: (v) => v.toRupiah(compact: true),
  series: [
    AppLineSeries(
      name: 'Pemasukan',
      points: const [
        AppChartPoint(label: 'Jan', value: 12000000),
        AppChartPoint(label: 'Feb', value: 15500000),
        AppChartPoint(label: 'Mar', value: 14000000),
        AppChartPoint(label: 'Apr', value: 21000000),
        AppChartPoint(label: 'Mei', value: 24500000),
      ],
    ),
    AppLineSeries(
      name: 'Pengeluaran',
      color: context.uiTheme.warning,
      showArea: false,
      dashed: true,
      points: const [
        AppChartPoint(label: 'Jan', value: 8000000),
        AppChartPoint(label: 'Feb', value: 9200000),
        AppChartPoint(label: 'Mar', value: 10500000),
        AppChartPoint(label: 'Apr', value: 11200000),
        AppChartPoint(label: 'Mei', value: 12800000),
      ],
    ),
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Garis Lurus Tanpa Area',
      description:
          'Set curved: false dan showArea: false untuk grafik garis tegas.',
      code: '''AppLineChart(
  height: sizeHeight(190),
  series: [
    AppLineSeries(
      name: 'Pengunjung',
      curved: false,
      showArea: false,
      color: context.uiTheme.info,
      points: const [
        AppChartPoint(label: 'Sen', value: 120),
        AppChartPoint(label: 'Sel', value: 185),
        AppChartPoint(label: 'Rab', value: 160),
        AppChartPoint(label: 'Kam', value: 240),
        AppChartPoint(label: 'Jum', value: 210),
      ],
    ),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppBarChart.
const barChartDoc = ComponentDoc(
  title: 'AppBarChart',
  summary:
      'Bar Chart berbasis Pure CustomPainter yang mendukung orientasi vertikal & horizontal, mode single, grouped, dan stacked, gradient warna bar, serta tooltip interaktif.',
  keyParameters: [
    ParamDoc(
      name: 'mode',
      type: 'AppBarChartMode',
      description: 'AppBarChartMode.single, grouped (default), atau stacked.',
    ),
    ParamDoc(
      name: 'direction',
      type: 'Axis',
      description: 'Axis.vertical (default) atau Axis.horizontal.',
    ),
    ParamDoc(
      name: 'showValues',
      type: 'bool',
      description: 'Menampilkan angka nilai di atas/ujung setiap bar.',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Grouped & Stacked',
      description:
          'Bandingkan beberapa seri secara berdampingan (grouped) atau bertumpuk (stacked).',
      code: '''AppBarChart(
  mode: AppBarChartMode.grouped, // atau AppBarChartMode.stacked
  isLoading: isLoading,
  series: [
    AppBarSeries(
      name: 'Online',
      color: context.uiTheme.primary,
      points: const [
        AppChartPoint(label: 'Q1', value: 45),
        AppChartPoint(label: 'Q2', value: 62),
        AppChartPoint(label: 'Q3', value: 58),
        AppChartPoint(label: 'Q4', value: 84),
      ],
    ),
    AppBarSeries(
      name: 'Offline',
      color: context.uiTheme.success,
      points: const [
        AppChartPoint(label: 'Q1', value: 30),
        AppChartPoint(label: 'Q2', value: 40),
        AppChartPoint(label: 'Q3', value: 35),
        AppChartPoint(label: 'Q4', value: 52),
      ],
    ),
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Horizontal Bar Chart',
      description:
          'Gunakan direction: Axis.horizontal untuk peringkat kategori atau top produk.',
      code: '''AppBarChart(
  mode: AppBarChartMode.single,
  direction: Axis.horizontal,
  showValues: true,
  series: [
    AppBarSeries(
      name: 'Penjualan',
      gradientColors: [context.uiTheme.primary, context.uiTheme.info],
      points: const [
        AppChartPoint(label: 'Elektronik', value: 840),
        AppChartPoint(label: 'Fashion', value: 620),
        AppChartPoint(label: 'Makanan', value: 510),
        AppChartPoint(label: 'Kesehatan', value: 390),
      ],
    ),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppPieChart.
const pieChartDoc = ComponentDoc(
  title: 'AppPieChart (Pie & Donut)',
  summary:
      'Pie & Donut Chart berbasis Pure CustomPainter dengan animasi sweep 360°, slice pop-out saat di-tap/hover, center content pada mode donut, dan legend interaktif.',
  keyParameters: [
    ParamDoc(
      name: 'innerRadiusRatio',
      type: 'double',
      description: '0.0 untuk Pie penuh; 0.58 (default) untuk Donut.',
    ),
    ParamDoc(
      name: 'centerTitle / centerValue',
      type: 'String?',
      description: 'Teks ringkasan di tengah lingkaran Donut.',
    ),
    ParamDoc(
      name: 'sliceGapDegrees',
      type: 'double',
      description: 'Jarak celah antar potongan slice (default 2.0 derajat).',
    ),
  ],
  examples: [
    CodeExampleItem(
      label: '1. Donut Chart',
      description:
          'Mode default dengan innerRadiusRatio: 0.58 dan teks ringkasan di bagian tengah.',
      code: '''AppPieChart(
  centerTitle: 'Total',
  centerValue: 'Rp 120 Jt',
  isLoading: isLoading,
  slices: const [
    AppPieSlice(label: 'Produk A', value: 45),
    AppPieSlice(label: 'Produk B', value: 30),
    AppPieSlice(label: 'Produk C', value: 15),
    AppPieSlice(label: 'Lainnya', value: 10),
  ],
)''',
    ),
    CodeExampleItem(
      label: '2. Pie Chart Penuh',
      description:
          'Set innerRadiusRatio: 0.0 untuk tampilan Pie penuh tanpa lubang tengah.',
      code: '''const AppPieChart(
  innerRadiusRatio: 0.0,
  slices: [
    AppPieSlice(label: 'Mobile', value: 62),
    AppPieSlice(label: 'Web', value: 26),
    AppPieSlice(label: 'Desktop', value: 12),
  ],
)''',
    ),
  ],
);

/// Dokumentasi AppSparkline.
const sparklineDoc = ComponentDoc(
  title: 'AppSparkline',
  summary:
      'Mini trend chart tanpa axis/grid yang ringkas untuk disematkan di AppCard.stat atau sel AppDataTable, mendukung mode garis/area dan mini bar.',
  examples: [
    CodeExampleItem(
      label: '1. Line & Bar Sparkline',
      description:
          'Warna otomatis hijau (naik) atau merah (turun) bila autoTrendColor: true.',
      code: '''AppCard(
  child: Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Traffic Mingguan'),
            Text('+18.2%', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      const SizedBox(width: 12),
      const AppSparkline(
        width: 110,
        height: 44,
        values: [12, 16, 14, 22, 19, 28, 34],
      ),
    ],
  ),
)

const AppSparkline(
  style: AppSparklineStyle.bar,
  values: [20, 18, 25, 14, 16, 12, 9],
)''',
    ),
  ],
);

/// Dokumentasi AppGaugeChart.
const gaugeChartDoc = ComponentDoc(
  title: 'AppGaugeChart',
  summary:
      'Gauge Chart setengah lingkaran (180°) berbasis Pure CustomPainter untuk menampilkan skor performa, SLA, atau utilisasi kuota dengan dukungan segmen warna maupun gradient.',
  examples: [
    CodeExampleItem(
      label: '1. Gradient & Segmented Gauge',
      description:
          'Atur rentang min/max, gradientColors, atau segments untuk zona warna status.',
      code: '''AppGaugeChart(
  value: 78,
  min: 0,
  max: 100,
  label: 'Skor Performa',
  formattedValue: '78%',
  subtitle: 'Sangat Baik',
  gradientColors: [
    context.uiTheme.warning,
    context.uiTheme.success,
  ],
)

AppGaugeChart(
  value: 64,
  label: 'Kuota Storage',
  formattedValue: '64 GB',
  subtitle: 'dari 100 GB',
  segments: [
    AppGaugeSegment(ratio: 50, color: context.uiTheme.success),
    AppGaugeSegment(ratio: 30, color: context.uiTheme.warning),
    AppGaugeSegment(ratio: 20, color: context.uiTheme.danger),
  ],
)''',
    ),
  ],
);

