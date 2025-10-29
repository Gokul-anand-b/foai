import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:io' show Platform;

class SafetyApiService {
  // Safety score API runs on port 8001
  static String get baseUrl {
    // Allow overriding at build time: --dart-define=SAFETY_API_BASE=http://host:8001/api
    const override = String.fromEnvironment('SAFETY_API_BASE');
    if (override.isNotEmpty) return override;

    if (kIsWeb) {
      // Web app in same machine/browser
      return 'http://127.0.0.1:8000/api';
    }

    // Desktop platforms running locally
    if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      return 'http://127.0.0.1:8000/api';
    }

    // Android emulator uses special loopback
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:8000/api';
    }

    // iOS simulator
    if (!kIsWeb && Platform.isIOS) {
      return 'http://127.0.0.1:8000/api';
    }

    // Fallback for physical devices on LAN: replace with your PC IP if needed
    return 'http://192.168.1.2:8000/api';
  }

  // Get headers
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
    };
  }

  // Generic HTTP GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic HTTP POST request
  static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> data, {bool requireAuth = false}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(),
        body: json.encode(data),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        final errorBody = json.decode(response.body);
        throw Exception(errorBody['error'] ?? 'Request failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
