class AuthUser {
  const AuthUser({
    required this.fullName,
    required this.email,
    this.phoneNumber = '',
    this.age,
    this.address = '',
    this.id,
  });

  final String fullName;
  final String email;
  final String phoneNumber;
  final int? age;
  final String address;
  final String? id;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    final rawAge = json['age'];
    return AuthUser(
      fullName: '${json['full_name'] ?? json['name'] ?? ''}',
      email: '${json['email'] ?? ''}',
      phoneNumber: '${json['phone_number'] ?? ''}',
      age: rawAge is int ? rawAge : int.tryParse('$rawAge'),
      address: '${json['address'] ?? ''}',
      id:
          '${json['id'] ?? json['user_id'] ?? json['caregiver_id'] ?? ''}'
              .isEmpty
          ? null
          : '${json['id'] ?? json['user_id'] ?? json['caregiver_id']}',
    );
  }
}
