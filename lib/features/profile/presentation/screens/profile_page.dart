import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/state_enum.dart';
import 'package:tourism_kg/core/extension/responsive_layout_extension.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart';
import 'package:tourism_kg/features/profile/presentation/bloc/profile/profile_bloc.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _loginController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneNumberController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<ProfileBloc>()..add(ProfileFetched()),
      child: Scaffold(
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state.status == BaseStatus.success &&
                state.userProfile != null) {
              final user = state.userProfile!;
              _loginController.text = user.login;
              _firstNameController.text = user.firstName ?? '';
              _lastNameController.text = user.lastName ?? '';
              _phoneNumberController.text = user.phoneNumber ?? '';

              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text('Данные успешно обновлен!')),
                );
            }
            if (state.status == BaseStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage ?? 'Произошла ошибка'),
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == BaseStatus.initial ||
                (state.status == BaseStatus.loading &&
                    state.userProfile == null)) {
              return const Center(
                child: CupertinoActivityIndicator(radius: 20),
              );
            }

            final validationErrors = state.validationErrors ?? {};
            final isUpdating = state.status == BaseStatus.loading;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                35.verticalSpace,
                BaseTextField(
                  controller: _loginController,

                  hintText: 'Логин',

                  errorText: validationErrors['login']?.first,
                ),
                24.verticalSpace,
                BaseTextField(
                  controller: _firstNameController,
                  hintText: 'Имя',
                  errorText: validationErrors['first_name']?.first,
                ),
                24.verticalSpace,
                BaseTextField(
                  controller: _lastNameController,
                  hintText: 'Фамилия',
                  errorText: validationErrors['last_name']?.first,
                ),
                24.verticalSpace,
                BaseTextField(
                  controller: _phoneNumberController,
                  keyboardType: TextInputType.phone,

                  hintText: 'Номер телефона',
                  errorText: validationErrors['phone_number']?.first,
                ),
                const SizedBox(height: 32),
                BaseElevatedButton(
                  onPressed: isUpdating
                      ? null
                      : () {
                          context.read<ProfileBloc>().add(
                            ProfileUpdateSubmitted(
                              UpdateProfileParams(
                                login: _loginController.text,
                                firstName: _firstNameController.text,
                                lastName: _lastNameController.text,
                                phoneNumber: _phoneNumberController.text,
                              ),
                            ),
                          );
                        },

                  child: isUpdating
                      ? const CircularProgressIndicator(strokeWidth: 2)
                      : const Text('СОХРАНИТЬ'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
