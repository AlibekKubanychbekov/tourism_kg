import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/base/base_usecase.dart';
import 'package:tourism_kg/core/enum/state_enum.dart';
import 'package:tourism_kg/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/usecases/get_user_profile.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required GetUserProfileUseCase getUserProfile,
    required UpdateUserProfileUseCase updateUserProfile,
  }) : _getUserProfile = getUserProfile,
       _updateUserProfile = updateUserProfile,
       super(const ProfileState()) {
    on<ProfileFetched>(_onProfileFetched);
    on<ProfileUpdateSubmitted>(_onProfileUpdateSubmitted);
  }
  final GetUserProfileUseCase _getUserProfile;
  final UpdateUserProfileUseCase _updateUserProfile;

  Future<void> _onProfileFetched(
    ProfileFetched event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await _getUserProfile(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BaseStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (user) =>
          emit(state.copyWith(status: BaseStatus.success, userProfile: user)),
    );
  }

  Future<void> _onProfileUpdateSubmitted(
    ProfileUpdateSubmitted event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading, validationErrors: {}));
    final result = await _updateUserProfile(event.params);
    result.fold(
      (failure) {
        if (failure is ValidationFailure) {
          emit(
            state.copyWith(
              status: BaseStatus.failure,
              validationErrors: failure.errors,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: BaseStatus.failure,
              errorMessage: failure.message,
            ),
          );
        }
      },
      (user) =>
          emit(state.copyWith(status: BaseStatus.success, userProfile: user)),
    );
  }
}
