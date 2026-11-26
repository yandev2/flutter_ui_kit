import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/theme/theme.dart';
import 'docs/theme_and_extension_docs.dart';
import 'widgets/code_preview_dialog.dart';
import 'typography_demo_page.dart';
import 'animation_demo_page.dart';
import 'date_extension_demo_page.dart';
import 'num_extension_demo_page.dart';
import 'currency_extension_demo_page.dart';
import 'string_extension_demo_page.dart';
import 'widget_extension_demo_page.dart';
import 'glassy_extension_demo_page.dart';
import 'currency_formatter_demo_page.dart';
import 'generic_formatters_demo_page.dart';
import 'app_button_demo_page.dart';
import 'app_dialog_demo_page.dart';
import 'app_bottom_navigation_demo_page.dart';
import 'app_segmented_switch_demo_page.dart';
import 'app_switch_button_demo_page.dart';
import 'app_date_picker_demo_page.dart';
import 'app_year_picker_demo_page.dart';
import 'app_time_picker_demo_page.dart';
import 'app_month_picker_demo_page.dart';
import 'app_dropdown_demo_page.dart';
import 'app_text_field_demo_page.dart';
import 'app_otp_demo_page.dart';
import 'app_image_upload_demo_page.dart';
import 'app_file_upload_demo_page.dart';
import 'app_snackbar_demo_page.dart';
import 'app_dashboard_appbar_demo_page.dart';
import 'app_main_appbar_demo_page.dart';
import 'app_detail_appbar_demo_page.dart';
import 'app_timeline_demo_page.dart';
import 'app_progress_bar_demo_page.dart';
import 'app_progress_circle_demo_page.dart';
import 'app_image_demo_page.dart';
import 'app_checkbox_demo_page.dart';
import 'app_divider_demo_page.dart';
import 'app_card_demo_page.dart';
import 'app_badge_demo_page.dart';
import 'app_avatar_demo_page.dart';
import 'app_bottom_sheet_demo_page.dart';
import 'app_state_view_demo_page.dart';
import 'app_alert_demo_page.dart';
import 'app_accordion_demo_page.dart';
import 'app_loading_overlay_demo_page.dart';
import 'app_date_range_picker_demo_page.dart';
import 'app_search_bar_demo_page.dart';
import 'app_quantity_stepper_demo_page.dart';
import 'app_data_table_demo_page.dart';
import 'app_line_chart_demo_page.dart';
import 'app_bar_chart_demo_page.dart';
import 'app_pie_chart_demo_page.dart';
import 'app_sparkline_demo_page.dart';
import 'app_gauge_chart_demo_page.dart';
void main() {
  runApp(const MyApp());
}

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
          title: 'UI Component Example',
          theme: AppTheme.lightThemeFor(context).copyWith(
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              iconTheme: IconThemeData(color: Colors.white),
            ),
            extensions: <ThemeExtension<dynamic>>[
              AppTheme.defaultUIComponentThemeLight.copyWith(
                primary: Colors.indigo,
                success: Colors.teal,
              ),
            ],
          ),
          darkTheme: AppTheme.darkThemeFor(context),
          themeMode: ThemeMode.light,
          builder: (context, child) {
            return MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.0,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: const MyHomePage(),
        );
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'UI Component',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: size(20),
          ),
        ),
        actions: const [
          DemoCodeActionButton(doc: appSetupDoc),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.md),
        children: [
          _buildMenuCard(
            context,
            title: 'Typography',
            description: 'Semua text styles bawaan Flutter TextTheme',
            icon: Icons.text_fields,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TypographyDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Animations',
            description: 'Widget extension untuk float & shake animasi',
            icon: Icons.animation,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AnimationDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Date Extension',
            description: 'Format Date ke String dan sebaliknya',
            icon: Icons.date_range,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DateExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Number Extension',
            description: 'Format Persentase & Ribuan',
            icon: Icons.numbers,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NumExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Currency Extension',
            description: 'Format Uang Lengkap (Rupiah, Dollar)',
            icon: Icons.attach_money,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CurrencyExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'String Extension',
            description: 'Manipulasi String, Validator, Parsing',
            icon: Icons.text_format,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StringExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Widget Extension',
            description: 'UI Deklaratif (No Nesting Hell)',
            icon: Icons.widgets,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WidgetExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Glassy Extension',
            description: 'Efek Glassmorphism Modern',
            icon: Icons.blur_on,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GlassyExtensionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Currency Formatter',
            description: 'Input TextField Mata Uang',
            icon: Icons.input,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CurrencyFormatterDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Generic Formatters',
            description: 'Masking, Anti-Spasi, Kapitalisasi',
            icon: Icons.auto_fix_high,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GenericFormattersDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Button Component',
            description: 'Tombol Fleksibel (Solid, Outline, dll)',
            icon: Icons.smart_button,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppButtonDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Dialog Component',
            description: 'Dialog Dinamis (Success, Error, dll)',
            icon: Icons.window,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDialogDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Bottom Navigation',
            description: 'Navigasi Bawah Animatif',
            icon: Icons.horizontal_split,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppBottomNavigationDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Segmented Switch',
            description: 'Pilihan opsi beranimasi (Sliding)',
            icon: Icons.toggle_on,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSegmentedSwitchDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Switch Button',
            description: 'Tombol Switch (Toggle) dengan Judul & Deskripsi',
            icon: Icons.toggle_on_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSwitchButtonDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Date Picker',
            description: 'Pemilih Tanggal dengan Popup Interaktif',
            icon: Icons.calendar_month,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDatePickerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Year Picker',
            description: 'Pemilih Tahun dengan Scroll Wheel (3D)',
            icon: Icons.access_time_filled,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppYearPickerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Time Picker',
            description: 'Pemilih Waktu (Jam, Menit, Detik) dengan popup',
            icon: Icons.access_time,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppTimePickerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Month Picker',
            description: 'Pemilih Bulan dengan Scroll Wheel (3D)',
            icon: Icons.calendar_view_month,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppMonthPickerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Dropdown & Selection',
            description: 'Dropdown (Single/Multi) & Selection Components',
            icon: Icons.arrow_drop_down_circle,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDropdownDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Text & Password Field',
            description: 'Input teks dan password dengan strength indicator',
            icon: Icons.text_fields,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppTextFieldDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App OTP Form',
            description:
                'Form Input OTP Animatif dengan Fitur Auto-focus & Skeletonizer',
            icon: Icons.password,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AppOtpDemoPage()),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Image Upload',
            description: 'Komponen Upload Gambar (Kamera & Galeri)',
            icon: Icons.image,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppImageUploadDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App File Upload',
            description: 'Komponen Upload File Serbaguna',
            icon: Icons.file_upload,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppFileUploadDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Snackbar',
            description: 'Notifikasi Snackbar Dinamis (Success, Error)',
            icon: Icons.notifications,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSnackbarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Dashboard Appbar',
            description: 'Sliver Appbar bergaya Dashboard (Avatar & Tema)',
            icon: Icons.dashboard,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDashboardAppbarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Main Appbar',
            description: 'Sliver Appbar dengan Pencarian Parallax',
            icon: Icons.view_day,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppMainAppbarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Detail Appbar',
            description: 'Sliver Appbar bergaya kartu (Meringkuk di bawah)',
            icon: Icons.article,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDetailAppbarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Timeline',
            description: 'Komponen status/progress (Vertical & Horizontal)',
            icon: Icons.timeline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppTimelineDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Progress Bar',
            description: 'Bar persentase animasi dengan ikon opsional',
            icon: Icons.data_usage,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppProgressBarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Progress Circle',
            description: 'Progress lingkaran gradient, thumb, dan skeleton',
            icon: Icons.donut_large,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppProgressCircleDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Image',
            description: 'Gambar online dengan cache, skeleton, dan fallback',
            icon: Icons.photo_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppImageDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Checkbox',
            description: 'Checkbox bertema (solid, outline, tristate)',
            icon: Icons.check_box,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppCheckboxDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Divider',
            description: 'Garis pemisah solid, dashed, dan berlabel',
            icon: Icons.horizontal_rule,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDividerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Card',
            description: 'Kartu outlined, elevated, filled & stat KPI card',
            icon: Icons.credit_card,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppCardDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Badge & Chip',
            description: 'Tag status, counter badge notifikasi & filter chip',
            icon: Icons.label_outline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppBadgeDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Avatar & Group',
            description: 'Avatar foto/inisial, status online & avatar stack',
            icon: Icons.account_circle,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppAvatarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Bottom Sheet',
            description: 'Modal sheet custom, action sheet & konfirmasi',
            icon: Icons.vertical_align_top,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppBottomSheetDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'Empty & Error State',
            description: 'Placeholder data kosong & gagal muat dengan retry',
            icon: Icons.inbox_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppStateViewDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Alert',
            description: 'Banner inline info, success, warning & error',
            icon: Icons.campaign_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppAlertDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Accordion',
            description: 'Panel ekspansi & grup FAQ (exclusive/multi)',
            icon: Icons.expand_more,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppAccordionDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Loading Overlay',
            description: 'Overlay blocker loading deklaratif & imperatif',
            icon: Icons.hourglass_top,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppLoadingOverlayDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Date Range Picker',
            description: 'Pemilih rentang tanggal dengan preset cepat',
            icon: Icons.date_range_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDateRangePickerDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Search Bar',
            description: 'Kolom pencarian standalone dengan debounce & clear',
            icon: Icons.search,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSearchBarDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Quantity Stepper',
            description: 'Counter jumlah (- nilai +) dengan batas min/max',
            icon: Icons.exposure_plus_1,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppQuantityStepperDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Data Table',
            description: 'Tabel data generik (sort, select, striped, skeleton)',
            icon: Icons.table_chart_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppDataTableDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Line Chart',
            description: 'Grafik garis & area multi-series dengan tooltip interaktif',
            icon: Icons.show_chart,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppLineChartDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Bar Chart',
            description: 'Grafik batang vertical, horizontal, grouped & stacked',
            icon: Icons.bar_chart,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppBarChartDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Pie & Donut Chart',
            description: 'Grafik lingkaran & donat dengan slice pop-out & legend',
            icon: Icons.pie_chart_outline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppPieChartDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Sparkline',
            description: 'Mini trend chart garis & bar untuk kartu KPI / tabel',
            icon: Icons.ssid_chart,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSparklineDemoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: 'App Gauge Chart',
            description: 'Grafik gauge setengah lingkaran dengan segmen & gradient',
            icon: Icons.speed,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppGaugeChartDemoPage(),
                ),
              );
            },
          ),
          // Tambahkan komponen lain di sini nantinya (misal: Colors, Buttons, dll)
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: context.uiTheme.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: BorderSide(color: context.uiTheme.borderColor),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        leading: Container(
          padding: EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: context.uiTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Icon(icon, color: context.uiTheme.primary),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          description,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: context.uiTheme.hintColor),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: context.uiTheme.disabledColor,
        ),
        onTap: onTap,
      ),
    );
  }
}
