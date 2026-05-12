// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'glass_card.dart';
import 'tab_logger.dart';
import 'tab_routes.dart';
import 'tab_device_info.dart';
import 'tab_network.dart';
import '../core/devlens_controller.dart';

/// The main container for all DevLens debugging tools.
///
/// Features a tabbed interface for Logs, Network, Routes, and Device Info.
class DevLensPanel extends StatefulWidget {
  /// Creates a [DevLensPanel] widget.
  const DevLensPanel({super.key});

  @override
  State<DevLensPanel> createState() => _DevLensPanelState();
}

class _DevLensPanelState extends State<DevLensPanel>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.9, end: 1.0),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: ((scale - 0.9) * 10).clamp(0.0, 1.0),
              child: child,
            ),
          );
        },
        child: GlassCard(
          width: size.width * 0.9,
          height: size.height * 0.7,
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    TabLogger(),
                    TabNetwork(),
                    TabRoutes(),
                    TabDeviceInfo(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.blueAccent,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'DevLens',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: () => DevLensController.instance.togglePanel(),
            icon: const Icon(Icons.close_rounded, color: Colors.white54),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: _tabController,
      indicatorColor: Colors.blueAccent,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.white10,
      labelColor: Colors.white,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      unselectedLabelColor: Colors.white38,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      tabs: const [
        Tab(text: 'LOGS'),
        Tab(text: 'NETWORK'),
        Tab(text: 'ROUTES'),
        Tab(text: 'DEVICE'),
      ],
    );
  }
}
