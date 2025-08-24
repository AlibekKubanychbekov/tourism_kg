import 'package:get_it/get_it.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:tourism_kg/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:tourism_kg/features/profile/domain/repositories/profile_repository.dart';
import 'package:tourism_kg/features/profile/domain/usecases/delete_user_profile_usecase.dart';
import 'package:tourism_kg/features/profile/domain/usecases/get_user_by_id_usecase.dart';
import 'package:tourism_kg/features/profile/domain/usecases/get_user_profile.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart';
import 'package:tourism_kg/features/profile/presentation/bloc/detail/profile_detail_bloc.dart';
import 'package:tourism_kg/features/profile/presentation/bloc/profile/profile_bloc.dart';

class ProfileDi extends BaseDi {
  @override
  void setup(GetIt di) {
    di
      ..registerLazySingleton<ProfileRemoteDataSource>(
        () => ProfileRemoteDataSourceImpl(dio: di()),
      )
      ..registerLazySingleton<ProfileRepository>(
        () => ProfileRepositoryImpl(remoteDataSource: di()),
      )
      ..registerFactory(() => GetUserProfileUseCase(di()))
      ..registerFactory(() => UpdateUserProfileUseCase(di()))
      ..registerFactory(() => GetUserByIdUseCase(di()))
      ..registerFactory(() => DeleteUserProfileUseCase(di()))
      ..registerFactory(
        () => ProfileBloc(getUserProfile: di(), updateUserProfile: di()),
      )
      ..registerFactory(
        () => ProfileDetailBloc(getById: di(), delete: di(), rateUser: di()),
      );
  }
}
