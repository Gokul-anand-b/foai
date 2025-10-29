import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  // Register a new user
  static Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await ApiService.post(
        '/auth/register/',
        request.toJson(),
        requireAuth: false,
      );
      return AuthResponse.fromJson(response);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Login user
  static Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await ApiService.post(
        '/auth/login/',
        request.toJson(),
        requireAuth: false,
      );
      
      // Save auth token if available (for future JWT implementation)
      if (response.containsKey('tokens')) {
        final tokens = response['tokens'];
        if (tokens != null && tokens['access'] != null) {
          await ApiService.saveAuthToken(tokens['access']);
        }
      }
      
      return AuthResponse.fromJson(response);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // Get user profile
  static Future<User> getProfile() async {
    try {
      final response = await ApiService.get('/auth/profile/');
      return User.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get profile: $e');
    }
  }

  // Update user profile
  static Future<User> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await ApiService.put('/auth/profile/', data);
      return User.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  // Logout user
  static Future<void> logout() async {
    try {
      await ApiService.post('/auth/logout/', {});
      await ApiService.clearAuthToken();
    } catch (e) {
      // Even if logout fails on server, clear local token
      await ApiService.clearAuthToken();
      throw Exception('Logout failed: $e');
    }
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
  await ApiService.initialize();
  return ApiService.authToken != null;
  }
}