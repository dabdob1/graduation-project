import '../models/login_credentials.dart';
import '../models/signup_details.dart';

/// Frontend-ready authentication boundary for projects without a backend.
class MockAuthService {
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
