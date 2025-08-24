import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.secondaryColor,
      body: Center(
        child: AuthCardContainer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Регистрация',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),
              BaseTextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                hintText: 'Email',
              ),
              const SizedBox(height: 16),
              BaseTextField(controller: _loginController, hintText: 'Логин'),
              const SizedBox(height: 16),
              BaseTextField(
                controller: _passwordController,
                obscureText: true,
                hintText: 'Пароль',
              ),
              const SizedBox(height: 24),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  final isLoading = state.status == AuthStatus.loading;
                  return BaseElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            context.read<AuthBloc>().add(
                              RegisterSubmitted(
                                email: _emailController.text,
                                login: _loginController.text,
                                password: _passwordController.text,
                              ),
                            );
                          },
                    child: isLoading
                        ? const CupertinoActivityIndicator()
                        : const Text('ЗАРЕГИСТРИРОВАТЬСЯ'),
                  );
                },
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Уже есть аккаунт? Войти'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
