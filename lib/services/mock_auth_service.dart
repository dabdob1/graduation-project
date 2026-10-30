import '../models/login_credentials.dart';

/// Frontend-ready authentication boundary for projects without a backend.
class MockAuthService {
  Future<bool> signIn(LoginCredentials credentials) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return LoginValidation.email(credentials.email) == null &&
        LoginValidation.password(credentials.password) == null;
  }
}
