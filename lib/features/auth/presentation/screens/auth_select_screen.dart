import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/enum.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/theme/theme_mode_extension.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tourism_kg/features/auth/presentation/screens/telegram_login_page.dart';
import 'package:tourism_kg/features/auth/presentation/widgets/auth_card_container.dart';
import 'package:tourism_kg/features/tours/presentation/pages/register_page.dart';
import 'package:tourism_kg/features/tours/presentation/pages/signup/login_page.dart';
import 'package:url_launcher/url_launcher.dart';

class AuthSelectScreen extends StatelessWidget {
  const AuthSelectScreen({super.key});

  Future<void> _launchURL(String urlString, BuildContext context) async {
    final uri = Uri.parse(urlString);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не удалось открыть ссылку: $urlString')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthCardContainer(
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.telegramAuthUrl != null) {
            _launchURL(state.telegramAuthUrl!, context);
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BlocProvider.value(
                  value: BlocProvider.of<AuthBloc>(context),
                  child: const TelegramLoginPage(),
                ),
              ),
            );
          }
          if (state.status == AuthStatus.unauthenticated &&
              state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: ToursColors.color.likeColor.color(),
              ),
            );
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Добро пожаловать!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
            ),
            40.verticalSpace,
            BaseElevatedButton(
              backgroundColor: context.secondaryColor,
              onPressed: () {
                context.read<AuthBloc>().add(TelegramAuthUrlRequested());
              },
              child: const Text('Войти через Телеграм'),
            ),
            24.verticalSpace,
            BaseElevatedButton(
              backgroundColor: context.secondaryColor,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const LoginPage()),
                );
              },
              child: const Text('Войти через почту'),
            ),
            24.verticalSpace,
            BaseElevatedButton(
              backgroundColor: context.secondaryColor,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const RegisterPage()),
                );
              },
              child: const Text('Пройти регистрацию'),
            ),
          ],
        ),
      ),
    );
  }
}
