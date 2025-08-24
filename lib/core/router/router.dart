import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tourism_kg/app/view/main_app_shell.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/screens/auth_page.dart';
import 'package:tourism_kg/features/order/presentation/screens/create_order_page.dart';
import 'package:tourism_kg/features/profile/presentation/screens/profile_detail_page.dart';
import 'package:tourism_kg/features/tour/presentation/screens/create_tour_page.dart';
import 'package:tourism_kg/features/tours/presentation/pages/category/view/category_screen.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/home_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/home',
  refreshListenable: GoRouterRefreshStream(di<AuthBloc>().stream),
  routes: [
    GoRoute(path: '/auth', builder: (context, state) => const AuthPage()),
    ShellRoute(
      builder: (context, state, child) {
        return MainAppShell(child: child);
      },
      routes: [
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/categories',
          builder: (context, state) => const CategoryScreen(),
        ),
        GoRoute(
          path: '/create_order',
          builder: (context, state) => const CreateOrderPage(),
        ),
        GoRoute(
          path: '/create_tour',
          builder: (context, state) => const CreateTourPage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileDetailPage(userId: 2),
        ),
      ],
    ),
  ],
  redirect: (context, state) {
    final authState = di<AuthBloc>().state;
    final isAuthenticated = authState.status == AuthStatus.authenticated;
    final isAuthenticating =
        authState.status == AuthStatus.loading ||
        authState.status == AuthStatus.unknown;

    final isAuthRoute = state.matchedLocation == '/auth';

    if (isAuthenticating) {
      return null;
    }

    if (!isAuthenticated && !isAuthRoute) {
      return '/auth';
    }

    if (isAuthenticated && isAuthRoute) {
      return '/home';
    }

    return null;
  },
);

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
