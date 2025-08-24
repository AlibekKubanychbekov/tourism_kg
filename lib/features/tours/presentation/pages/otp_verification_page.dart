import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';
import 'package:tourism_kg/features/tours/presentation/pages/home/home_screen.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});
  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      body: Center(
        child: AuthCardContainer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Подтверждение',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return Text(
                    'Код подтверждения был отправлен на ${state.email ?? 'вашу почту'}.',
                    textAlign: TextAlign.center,
                  );
                },
              ),
              16.verticalSpace,
              BaseTextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                hintText: 'Введите OTP Код',
              ),
              24.verticalSpace,
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state.status == AuthStatus.authenticated) {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      final isLoading = state.status == AuthStatus.loading;
                      return BaseElevatedButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                context.read<AuthBloc>().add(
                                  OtpSubmitted(_otpController.text),
                                );
                              },
                        child: isLoading
                            ? const CupertinoActivityIndicator()
                            : const Text('ПОДТВЕРДИТЬ'),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
