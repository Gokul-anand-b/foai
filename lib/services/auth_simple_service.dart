import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class SimpleAuthService {
  static const String _profileKey = 'simple_profile';

  static Future<Map<String, dynamic>> register({
    required String name,
    required String phone,
    required String emergencyName,
    required String emergencyPhone,
    String? password,
  }) async {
    final resp = await ApiService.post(
      '/simple/register/',
      {
        'name': name,
        'phone': phone,
        'emergency_name': emergencyName,
        'emergency_phone': emergencyPhone,
        if (password != null && password.isNotEmpty) 'password': password,
      },
      requireAuth: false,
    );
    await _saveProfile(resp);
    return resp;
  }

  static Future<Map<String, dynamic>> login({
    required String phone,
    String? password,
  }) async {
    final resp = await ApiService.post(
      '/simple/login/',
      { 'phone': phone, if (password != null && password.isNotEmpty) 'password': password },
      requireAuth: false,
    );
    await _saveProfile(resp);
    return resp;
  }

  static Future<void> _saveProfile(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(data));
  }

  static Future<Map<String, dynamic>?> getSavedProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  static Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
  }
}


