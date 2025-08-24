import 'package:dio/dio.dart';
import 'package:tourism_kg/features/profile/data/models/user_profile_model.dart';
import 'package:tourism_kg/features/profile/domain/usecases/update_user_profile.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> updateUserProfile(UpdateProfileParams params);
  Future<UserProfileModel> getUserProfile();
  Future<UserProfileModel> getUserById({required int id});
  Future<void> deleteUserProfile({required int id});
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({required this.dio});
  final Dio dio;

  @override
  Future<UserProfileModel> getUserProfile() async {
    final response = await dio.get<Map<String, dynamic>>('/user/profile/');
    return UserProfileModel.fromJson(response.data!);
  }

  @override
  Future<UserProfileModel> getUserById({required int id}) async {
    final response = await dio.get<Map<String, dynamic>>('/user/$id/');
    return UserProfileModel.fromJson(response.data!);
  }

  @override
  Future<void> deleteUserProfile({required int id}) async {
    await dio.delete<Map<String, dynamic>>('/user/$id/');
  }

  @override
  Future<UserProfileModel> updateUserProfile(UpdateProfileParams params) async {
    final response = await dio.patch<Map<String, dynamic>>(
      '/user/profile/',
      data: params.toJson(),
    );
    return UserProfileModel.fromJson(response.data!);
  }
}
