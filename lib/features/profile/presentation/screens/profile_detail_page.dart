import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/profile_detail_status.dart';
import 'package:tourism_kg/core/service/service_locator.dart';
import 'package:tourism_kg/core/theme/base_colors.dart';
import 'package:tourism_kg/core/utils/base_elevated_button.dart';
import 'package:tourism_kg/core/utils/base_text_field.dart';
import 'package:tourism_kg/features/profile/presentation/bloc/detail/profile_detail_bloc.dart';

class ProfileDetailPage extends StatelessWidget {
  const ProfileDetailPage({required this.userId, super.key});
  final int userId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          di<ProfileDetailBloc>()..add(ProfileDetailFetched(userId)),
      child: const ProfileDetailView(),
    );
  }
}

class ProfileDetailView extends StatefulWidget {
  const ProfileDetailView({super.key});
  @override
  State<ProfileDetailView> createState() => _ProfileDetailViewState();
}

class _ProfileDetailViewState extends State<ProfileDetailView> {
  final _ratingController = TextEditingController();

  @override
  void dispose() {
    _ratingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль пользователя')),
      body: BlocConsumer<ProfileDetailBloc, ProfileDetailState>(
        listener: (context, state) {
          if (state.status == ProfileDetailStatus.deleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Пользователь удален')),
            );
            Navigator.of(context).pop();
          }
          if (state.status == ProfileDetailStatus.ratingSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Спасибо за вашу оценку!'),
                backgroundColor: ToursColors.color.ratingColor.color(),
              ),
            );
            _ratingController.clear();
          }
          if (state.status == ProfileDetailStatus.failure &&
              state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.status == ProfileDetailStatus.loading ||
              state.status == ProfileDetailStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.user != null) {
            final user = state.user!;
            final isDeleting = state.status == ProfileDetailStatus.deleting;
            final isRating =
                state.status == ProfileDetailStatus.ratingInProgress;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Text(
                      '@${user.login}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  Center(
                    child: Text(
                      '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim(),
                    ),
                  ),
                  const Divider(height: 32),
                  Text(
                    'Оценить пользователя',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: BaseTextField(
                          controller: _ratingController,
                          hintText: 'Оценка (1-5)',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      BaseElevatedButton(
                        isLoading: isRating,
                        onPressed: () {
                          final score = int.tryParse(_ratingController.text);
                          if (score != null) {
                            context.read<ProfileDetailBloc>().add(
                              UserRated(ratedUserId: user.id, score: score),
                            );
                          }
                        },
                        text: 'Оценить',
                      ),
                    ],
                  ),
                  const Spacer(),
                  BaseElevatedButton(
                    onPressed: isDeleting
                        ? null
                        : () {
                            context.read<ProfileDetailBloc>().add(
                              ProfileDeleted(user.id),
                            );
                          },
                    isLoading: isDeleting,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text('Удалить пользователя'),
                  ),
                ],
              ),
            );
          }
          return Center(
            child: Text(state.message ?? 'Не удалось загрузить профиль'),
          );
        },
      ),
    );
  }
}
