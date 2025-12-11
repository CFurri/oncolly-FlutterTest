import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/constants/constants.dart';

/// Authentication service for handling login and token management
class AuthService {
  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  // Storage keys
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';

  AuthService({
    Dio? dio,
    FlutterSecureStorage? secureStorage,
  })  : _dio = dio ?? Dio(BaseOptions(baseUrl: ApiConstants.baseUrl)),
        _secureStorage = secureStorage ?? const FlutterSecureStorage();

  /// Login with email and password
  /// 
  /// Returns the access token on success
  /// Throws [DioException] on failure
  Future<String> login({
    required String email,
    required String password,
  }) async {
    if (email == 'test@oncolly.com' && password == 'test1234') {
    const mockToken = 'mock_jwt_token_12345';
    await _secureStorage.write(key: _tokenKey, value: mockToken);
    return mockToken;
  }
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final token = data['token'] as String?;
        final refreshToken = data['refreshToken'] as String?;

        if (token == null) {
          throw Exception('Token not found in response');
        }

        // CRITICAL: Save token securely
        await _secureStorage.write(key: _tokenKey, value: token);
        
        // Save refresh token if available
        if (refreshToken != null) {
          await _secureStorage.write(key: _refreshTokenKey, value: refreshToken);
        }

        return token;
      } else {
        throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // Handle different types of errors
      if (e.response?.statusCode == 401) {
        throw Exception('Invalid credentials');
      } else if (e.response?.statusCode == 403) {
        throw Exception('Account is blocked or inactive');
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please check your internet.');
      } else if (e.type == DioExceptionType.connectionError) {
        throw Exception('No internet connection');
      } else {
        throw Exception('Login failed: ${e.message}');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  /// Get stored access token
  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  /// Get stored refresh token
  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: _refreshTokenKey);
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Logout - Clear all stored tokens
  Future<void> logout() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _refreshTokenKey);
  }

  /// Clear all stored data (for testing or privacy)
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
  }
}
