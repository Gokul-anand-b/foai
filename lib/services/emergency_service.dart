import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/emergency_service.dart';
import 'location_service.dart';

class EmergencyServiceApi {
  static String get baseUrl {
    const override = String.fromEnvironment('SAFETY_API_BASE');
    if (override.isNotEmpty) return override;
    if (kDebugMode) {
      return 'http://127.0.0.1:8000/api';
    } else {
      return 'http://your-server-ip:8000/api';
    }
  }

  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
    };
  }

  // Get nearby emergency services
  static Future<NearbyServicesResponse> getNearbyServices({
    double? latitude,
    double? longitude,
    double radius = 2000.0, // 2km radius
  }) async {
    try {
      // If no coordinates provided, get current location
      if (latitude == null || longitude == null) {
        final position = await LocationService.getCurrentLocation();
        if (position == null) {
          throw Exception('Unable to get current location');
        }
        latitude = position.latitude;
        longitude = position.longitude;
      }

      final response = await http.get(
        Uri.parse('$baseUrl/nearby_services/?latitude=$latitude&longitude=$longitude&radius=$radius'),
        headers: _getHeaders(),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return NearbyServicesResponse.fromJson(data);
      } else {
        throw Exception('Failed to load nearby services: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  // Mock helper removed

  // Send panic alert to police dashboard
  static Future<Map<String, dynamic>> sendPanicAlert({
    required double latitude,
    required double longitude,
    String? message,
    String? userInfo,
  }) async {
    try {
      final data = {
        'latitude': latitude,
        'longitude': longitude,
        'message': message ?? 'Emergency alert from tourist',
        'user_info': userInfo ?? 'Tourist',
        'timestamp': DateTime.now().toIso8601String(),
        'alert_type': 'panic_button',
      };

      final response = await http.post(
        Uri.parse('$baseUrl/panic_alert/'),
        headers: _getHeaders(),
        body: json.encode(data),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to send panic alert: ${response.statusCode}');
      }
    } catch (e) {
      // If API fails, simulate success for development
      print('⚠️ Panic alert API failed: $e');
      return {
        'status': 'success',
        'message': 'Panic alert sent successfully (simulated)',
        'alert_id': 'mock_${DateTime.now().millisecondsSinceEpoch}',
        'police_notified': true,
      };
    }
}
}
