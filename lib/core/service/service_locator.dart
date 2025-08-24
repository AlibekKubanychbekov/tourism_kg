import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tourism_kg/core/base/base_di.dart';
import 'package:tourism_kg/core/network/auth_interceptor.dart';
import 'package:tourism_kg/core/settings/storage.dart';
import 'package:tourism_kg/features/auth/presentation/di/auth_di.dart';
import 'package:tourism_kg/features/order/presentation/di/order_di.dart';
import 'package:tourism_kg/features/payment/presentation/di/payment_di.dart';
import 'package:tourism_kg/features/profile/presentation/di/profile_di.dart';
import 'package:tourism_kg/features/rating/presentation/di/rating_di.dart';
import 'package:tourism_kg/features/tour/presentation/di/tour_di.dart';
import 'package:tourism_kg/features/tours/presentation/di/main_di.dart';

final di = GetIt.instance;

Future<void> setup() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  di
    ..registerLazySingleton(() => sharedPrefs)
    ..registerLazySingleton(() => SharedPref(prefs: di()))
    ..registerLazySingleton(() => const FlutterSecureStorage())
    ..registerLazySingleton<Dio>(() {
      final dio = Dio(
        BaseOptions(
          baseUrl: 'http://35.225.244.52:8000',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
      dio.interceptors.add(AuthInterceptor(dio));
      return dio;
    });
  final modules = <BaseDi>[
    AuthDi(),
    ProfileDi(),
    MainDi(),
    TourDi(),
    RatingDi(),
    OrderDi(),
    PaymentDi(),
  ];
  for (final module in modules) {
    module.setup(di);
  }
}
