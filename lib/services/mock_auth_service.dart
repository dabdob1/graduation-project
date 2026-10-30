import '../models/login_credentials.dart';
import '../models/signup_details.dart';

/// Frontend-ready authentication boundary for projects without a backend.
class MockAuthService {
  Future<bool> requestPasswordReset(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return LoginValidation.email(email) == null;
  }

  Future<bool> verifyOtp({required String email, required String code}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return LoginValidation.email(email) == null && code.length == 4;
  }

  Future<bool> resendOtp(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return LoginValidation.email(email) == null;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return LoginValidation.email(email) == null &&
        LoginValidation.password(newPassword) == null;
  }

  Future<bool> createAccount({
    required SignUpDetails details,
    required LoginCredentials credentials,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return details.fullName.isNotEmpty &&
        details.phoneNumber.isNotEmpty &&
        details.age.isNotEmpty &&
        details.address.isNotEmpty &&
        LoginValidation.email(credentials.email) == null &&
        LoginValidation.password(credentials.password) == null;
  }

  Future<bool> continueSignUp(SignUpDetails details) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return details.fullName.isNotEmpty &&
        details.phoneNumber.isNotEmpty &&
        details.age.isNotEmpty &&
        details.address.isNotEmpty;
  }

  Future<bool> signIn(LoginCredentials credentials) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return LoginValidation.email(credentials.email) == null &&
        LoginValidation.password(credentials.password) == null;
  }
}
