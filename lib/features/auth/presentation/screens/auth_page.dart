import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/screens/auth_select_screen.dart';
import 'package:tourism_kg/features/tours/presentation/pages/otp_verification_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.awaitingOtpVerification) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => BlocProvider.value(
                value: BlocProvider.of<AuthBloc>(context),
                child: const OtpVerificationPage(),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: context.secondaryColor,
        body: const Center(child: AuthSelectScreen()),
      ),
    );
  }
}
