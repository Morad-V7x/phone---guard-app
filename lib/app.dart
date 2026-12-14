import 'package:flutter/material.dart';

import 'screens/alerts_screen.dart';
import 'screens/guard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'state/guard_controller.dart';
import 'theme/app_theme.dart';

class SentinelGuardApp extends StatefulWidget {
  const SentinelGuardApp({super.key});

  @override
  State<SentinelGuardApp> createState() => _SentinelGuardAppState();
}

class _SentinelGuardAppState extends State<SentinelGuardApp> {
  late final GuardController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GuardController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'حارس الهاتف',
      theme: buildAppTheme(),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: AppShell(controller: _controller),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({required this.controller, super.key});

  final GuardController controller;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  List<Widget> get _pages => [
        HomeScreen(
          controller: widget.controller,
          onOpenSection: (index) => setState(() => _selectedIndex = index),
        ),
        GuardScreen(controller: widget.controller),
        AlertsScreen(controller: widget.controller),
        SettingsScreen(controller: widget.controller),
      ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) => Scaffold(
        body: SafeArea(child: _pages[_selectedIndex]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'نظرة عامة',
            ),
            const NavigationDestination(
              icon: const Icon(Icons.shield_outlined),
              selectedIcon: const Icon(Icons.shield_rounded),
              label: 'الحراسة',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: widget.controller.unreadCount > 0,
                label: Text('${widget.controller.unreadCount}'),
                child: const Icon(Icons.notifications_none_rounded),
              ),
              selectedIcon: Badge(
                isLabelVisible: widget.controller.unreadCount > 0,
                label: Text('${widget.controller.unreadCount}'),
                child: const Icon(Icons.notifications_rounded),
              ),
              label: 'التنبيهات',
            ),
            const NavigationDestination(
              icon: Icon(Icons.tune_rounded),
              selectedIcon: Icon(Icons.tune_rounded),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
    );
  }
}
