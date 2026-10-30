/// Personal details collected on the first sign-up step.
class SignUpDetails {
  const SignUpDetails({
    required this.fullName,
    required this.phoneNumber,
    required this.age,
    required this.address,
  });

  final String fullName;
  final String phoneNumber;
  final String age;
  final String address;
}

abstract final class SignUpValidation {
  static String? fullName(String? value) => _required(value, 'Full name');

  static String? address(String? value) => _required(value, 'Address');

  static String? phoneNumber(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return 'Phone number is required';
    if (digits.length < 7 || digits.length > 15) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? age(String? value) {
    final parsedAge = int.tryParse((value ?? '').trim());
    if (parsedAge == null) return 'Enter your age';
    if (parsedAge < 1 || parsedAge > 120) return 'Enter a valid age';
    return null;
  }

  static String? _required(String? value, String label) =>
      value?.trim().isNotEmpty == true ? null : '$label is required';
}
