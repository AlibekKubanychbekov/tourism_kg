import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';

class TelegramLoginPage extends StatefulWidget {
  const TelegramLoginPage({super.key});
  @override
  State<TelegramLoginPage> createState() => _TelegramLoginPageState();
}

class _TelegramLoginPageState extends State<TelegramLoginPage> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.secondaryColor,
      body: Center(
        child: AuthCardContainer(
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.unauthenticated &&
                  state.message != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message!),
                    backgroundColor: AppColors.likeColor,
                  ),
                );
              }
              if (state.status == AuthStatus.authenticated) {
                // Navigator.of(context)...
              }
            },
            builder: (context, state) {
              final isLoading = state.status == AuthStatus.loading;
              final otpCodeSent = state.otpCodeSent;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Вход через Telegram',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        flex: 3,
                        child: BaseTextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          hintText: 'Введите номер телефона',
                          readOnly: !otpCodeSent,
                        ),
                      ),
                      8.horizontalSpace,
                      Expanded(
                        child: BaseElevatedButton(
                          onPressed: isLoading || otpCodeSent
                              ? null
                              : () {
                                  context.read<AuthBloc>().add(
                                    TelegramOtpRequested(_phoneController.text),
                                  );
                                },
                          text: 'OTP',
                        ),
                      ),
                    ],
                  ),
                  16.verticalSpace,
                  if (otpCodeSent)
                    BaseTextField(
                      controller: _otpController,
                      keyboardType: TextInputType.number,
                      hintText: 'OTP-код из Telegram',
                    ),
                  24.verticalSpace,
                  BaseElevatedButton(
                    onPressed: isLoading || !otpCodeSent
                        ? null
                        : () {
                            context.read<AuthBloc>().add(
                              LoginWithTelegramSubmitted(
                                phoneNumber: _phoneController.text,
                                otp: _otpController.text,
                              ),
                            );
                          },
                    child: isLoading
                        ? const CupertinoActivityIndicator()
                        : const Text('ВОЙТИ'),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
