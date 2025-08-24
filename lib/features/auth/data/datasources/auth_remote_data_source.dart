abstract class AuthRemoteDataSource {
  Future<void> registerWithEmail({
    required String email,
    required String login,
    required String password,
  });
  Future<void> loginWithEmail({
    required String email,
    required String password,
  });

  Future<void> loginWithTelegram({
    required String phoneNumber,
    required String otp,
  });

  Future<String> getTelegramAuthUrl();

  Future<void> verifyOtp({required String otp});

  Future<void> requestTelegramOtp({required String phoneNumber});

  Future<String> getOtpEmail();

  Future<void> forgotPassword({required String email});

  Future<String> refreshToken();

  Future<void> logout();
}
