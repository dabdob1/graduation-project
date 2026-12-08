import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/auth_user.dart';
import '../models/login_credentials.dart';
import '../models/signup_details.dart';

class AuthApiException implements Exception {
  const AuthApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Owns API calls and the persisted login session for the app.
class CareLoopAuthService {
  CareLoopAuthService({http.Client? client, FlutterSecureStorage? storage})
    : _client = client ?? http.Client(),
      _storage = storage ?? const FlutterSecureStorage();

  static final instance = CareLoopAuthService();
  static const _tokenKey = 'careloop_access_token';

  final http.Client _client;
  final FlutterSecureStorage _storage;

  AuthUser? currentUser;
  String? get accessToken => _accessToken;
  String? _accessToken;

  Uri _uri(String path) => Uri.parse('${ApiConfig.baseUrl}$path');

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, Object?>? body,
    String? token,
  }) async {
    try {
      final headers = <String, String>{'Accept': 'application/json'};
      if (body != null) headers['Content-Type'] = 'application/json';
      if (token != null) headers['Authorization'] = 'Bearer $token';
      final uri = _uri(path);
      final response = method == 'GET'
          ? await _client
                .get(uri, headers: headers)
                .timeout(const Duration(seconds: 15))
          : await _client
                .post(uri, headers: headers, body: jsonEncode(body))
                .timeout(const Duration(seconds: 15));
      final decoded = response.body.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(response.body);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final detail = decoded is Map ? decoded['detail'] : null;
        throw AuthApiException(
          detail?.toString() ?? 'Request failed (${response.statusCode}).',
          statusCode: response.statusCode,
        );
      }
      if (decoded is! Map<String, dynamic>) {
        throw const AuthApiException(
          'The server returned an unexpected response.',
        );
      }
      return decoded;
    } on AuthApiException {
      rethrow;
    } on FormatException {
      throw const AuthApiException('The server returned invalid data.');
    } on Exception {
      throw AuthApiException(
        'Could not reach ${ApiConfig.baseUrl}. Check that the backend is running and reachable from this device.',
      );
    }
  }

  Future<AuthUser> signIn(LoginCredentials credentials) async {
    final result = await _request(
      'POST',
      '/api/auth/login',
      body: {'email': credentials.email, 'password': credentials.password},
    );
    return _acceptSession(result);
  }

  Future<AuthUser> register({
    required SignUpDetails details,
    required LoginCredentials credentials,
  }) async {
    final result = await _request(
      'POST',
      '/api/auth/register',
      body: {
        'full_name': details.fullName,
        'phone_number': details.phoneNumber,
        'age': int.parse(details.age),
        'address': details.address,
        'email': credentials.email,
        'password': credentials.password,
      },
    );
    return _acceptSession(result);
  }

  Future<AuthUser> _acceptSession(Map<String, dynamic> result) async {
    final token = result['access_token'] as String?;
    if (token == null || token.isEmpty) {
      throw const AuthApiException(
        'The server response did not include an access token.',
      );
    }
    await _storage.write(key: _tokenKey, value: token);
    _accessToken = token;
    final rawUser = result['user'] ?? result['caregiver'];
    currentUser = rawUser is Map<String, dynamic>
        ? AuthUser.fromJson(rawUser)
        : null;
    // Always verify the token and use the canonical current-user endpoint.
    try {
      return await fetchCurrentUser();
    } on Exception {
      await signOut();
      rethrow;
    }
  }

  Future<AuthUser> fetchCurrentUser() async {
    final token = _accessToken ?? await _storage.read(key: _tokenKey);
    if (token == null || token.isEmpty) {
      throw const AuthApiException('No saved login session.');
    }
    _accessToken = token;
    try {
      final result = await _request('GET', '/api/auth/me', token: token);
      final rawUser = result['user'] is Map ? result['user'] : result;
      currentUser = AuthUser.fromJson(
        Map<String, dynamic>.from(rawUser as Map),
      );
      return currentUser!;
    } on AuthApiException catch (error) {
      if (error.statusCode == 401 || error.statusCode == 403) {
        await signOut();
      }
      rethrow;
    }
  }

  Future<AuthUser?> restoreSession() async {
    try {
      _accessToken = await _storage.read(key: _tokenKey);
      if (_accessToken == null) return null;
      return await fetchCurrentUser();
    } on Exception {
      return null;
    }
  }

  Future<void> signOut() async {
    _accessToken = null;
    currentUser = null;
    await _storage.delete(key: _tokenKey);
  }
}
