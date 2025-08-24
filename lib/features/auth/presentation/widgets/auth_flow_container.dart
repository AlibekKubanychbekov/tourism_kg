import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/home_screen.dart';
import 'package:tourism_kg/features/tours/presentation/pages/otp_verification_page.dart';
import 'package:tourism_kg/features/tours/presentation/pages/signup/login_page.dart';

class AuthFlowContainerScreen extends StatelessWidget {
  const AuthFlowContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<AuthBloc>(),
      child: const _AuthFlowView(),
    );
  }
}

class _AuthFlowView extends StatelessWidget {
  const _AuthFlowView();
  Widget _buildCurrentScreen(AuthState state) {
    switch (state.status) {
      case AuthStatus.awaitingOtpVerification:
        return const OtpVerificationPage();
      case AuthStatus.unauthenticated:
      case AuthStatus.unknown:
      case AuthStatus.loading:
        return const LoginPage();
      case AuthStatus.authenticated:
        return const HomeScreen();
      case AuthStatus.failure:
        throw UnimplementedError();
      case AuthStatus.passwordResetLinkSent:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.secondaryColor.withValues(alpha: 2),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                key: ValueKey(state.status),
                child: _buildCurrentScreen(state),
              );
            },
          ),
        ),
      ),
    );
  }
}
