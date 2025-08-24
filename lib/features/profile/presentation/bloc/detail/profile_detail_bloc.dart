import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tourism_kg/core/enum/profile_detail_status.dart';
import 'package:tourism_kg/features/profile/domain/entities/profile_entity.dart';
import 'package:tourism_kg/features/profile/domain/usecases/delete_user_profile_usecase.dart';
import 'package:tourism_kg/features/profile/domain/usecases/get_user_by_id_usecase.dart';
import 'package:tourism_kg/features/rating/domain/usecases/rate_user_usecase.dart';

part 'profile_detail_event.dart';
part 'profile_detail_state.dart';

class ProfileDetailBloc extends Bloc<ProfileDetailEvent, ProfileDetailState> {
  ProfileDetailBloc({
    required GetUserByIdUseCase getById,
    required DeleteUserProfileUseCase delete,
    required RateUserUseCase rateUser,
  }) : _getByIdUseCase = getById,
       _deleteUseCase = delete,
       _rateUserUseCase = rateUser,
       super(const ProfileDetailState()) {
    on<ProfileDetailFetched>(_onFetched);
    on<ProfileDeleted>(_onDeleted);
    on<UserRated>(_onUserRated);
  }

  final GetUserByIdUseCase _getByIdUseCase;
  final DeleteUserProfileUseCase _deleteUseCase;
  final RateUserUseCase _rateUserUseCase;

  Future<void> _onFetched(
    ProfileDetailFetched event,
    Emitter<ProfileDetailState> emit,
  ) async {
    emit(state.copyWith(status: ProfileDetailStatus.loading));
    final result = await _getByIdUseCase(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ProfileDetailStatus.failure,
          message: failure.message,
        ),
      ),
      (user) =>
          emit(state.copyWith(status: ProfileDetailStatus.success, user: user)),
    );
  }

  Future<void> _onDeleted(
    ProfileDeleted event,
    Emitter<ProfileDetailState> emit,
  ) async {
    emit(state.copyWith(status: ProfileDetailStatus.deleting));
    final result = await _deleteUseCase(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ProfileDetailStatus.success,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: ProfileDetailStatus.deleted)),
    );
  }

  Future<void> _onUserRated(
    UserRated event,
    Emitter<ProfileDetailState> emit,
  ) async {
    emit(state.copyWith(status: ProfileDetailStatus.ratingInProgress));
    final params = RateUserParams(
      ratedUserId: event.ratedUserId,
      score: event.score,
    );
    final result = await _rateUserUseCase(params);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ProfileDetailStatus.failure,
          message: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: ProfileDetailStatus.ratingSuccess)),
    );
  }
}
