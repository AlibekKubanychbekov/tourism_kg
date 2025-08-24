import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tourism_kg/core/widgets/main_bottom_navigation.dart';
import 'package:tourism_kg/core/widgets/search_banner.dart';

class MainAppShell extends StatelessWidget {
  const MainAppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: kToolbarHeight),
            child: child,
          ),
          const Positioned(
            top: kToolbarHeight,
            left: 0,
            right: 0,
            child: SearchBanner(),
          ),
        ],
      ),
      bottomNavigationBar: MainBottomNavigation(
        activeIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith('/categories')) {
      return 1;
    }
    if (location.startsWith('/create_order')) {
      return 2;
    }
    if (location.startsWith('/create_tour')) {
      return 3;
    }
    if (location.startsWith('/profile')) {
      return 4;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
      case 1:
        context.go('/categories');
      case 2:
        context.go('/create_order');
      case 3:
        context.go('/create_tour');
      case 4:
        context.go('/profile');
    }
  }
}
