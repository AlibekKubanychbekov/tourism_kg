import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
// ...

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Восстановление пароля')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.passwordResetLinkSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Ссылка для сброса пароля отправлена на вашу почту.',
                ),
                backgroundColor: Colors.green,
              ),
            );
          }
          // ... обработка ошибок
        },
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              BaseTextField(
                controller: emailController,
                hintText: 'Введите ваш Email',
              ),
              const SizedBox(height: 24),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return BaseElevatedButton(
                    isLoading: state.status == AuthStatus.loading,
                    onPressed: () => context.read<AuthBloc>().add(
                      ForgotPasswordRequested(emailController.text),
                    ),
                    text: 'Отправить',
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
