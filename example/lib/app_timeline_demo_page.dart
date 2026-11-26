import 'package:material_ui/material_ui.dart';
import 'package:ui_component_flutter/ui_component_flutter.dart';
import 'docs/feedback_and_navigation_docs.dart';
import 'widgets/code_preview_dialog.dart';

class AppTimelineDemoPage extends StatefulWidget {
  const AppTimelineDemoPage({super.key});

  @override
  State<AppTimelineDemoPage> createState() => _AppTimelineDemoPageState();
}

class _AppTimelineDemoPageState extends State<AppTimelineDemoPage> {
  bool _isLoading = false;
  Axis _direction = Axis.vertical;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'App Timeline',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: size(20),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Skeleton',
            icon: Icon(
              _isLoading ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: () {
              setState(() {
                _isLoading = !_isLoading;
              });
            },
          ),
          IconButton(
            tooltip: 'Toggle Direction',
            icon: Icon(
              _direction == Axis.vertical
                  ? Icons.horizontal_distribute
                  : Icons.vertical_align_bottom,
            ),
            onPressed: () {
              setState(() {
                _direction = _direction == Axis.vertical
                    ? Axis.horizontal
                    : Axis.vertical;
              });
            },
          ),
          const DemoCodeActionButton(doc: timelineDoc),
        ],
      ),
      backgroundColor: context.uiTheme.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DemoSectionHeader(
              title: 'Order Status',
              doc: timelineDoc,
              titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              padding: EdgeInsets.only(bottom: size(24)),
            ),
            AppTimeline(
              direction: _direction,
              isLoading: _isLoading,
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
                const AppTimelineNode(
                  title: 'Pembayaran Dikonfirmasi',
                  subtitle: '12 Agt 2026, 10:15 WIB',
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
                  subtitle: 'Estimasi tiba hari ini',
                  status: TimelineStatus.inactive,
                ),
                const AppTimelineNode(
                  title: 'Pesanan Diterima',
                  status: TimelineStatus.disabled,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
