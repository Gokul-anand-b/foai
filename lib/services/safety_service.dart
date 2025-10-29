import '../models/safety_score.dart';
import 'safety_api_service.dart';
import 'location_service.dart';

class SafetyService {
  // Get safety score for current location
  static Future<SafetyScore> getSafetyScoreForCurrentLocation() async {
    try {
      // Get current location
      final position = await LocationService.getCurrentLocation();
      if (position == null) {
        throw Exception('Unable to get current location');
      }

      return await getSafetyScoreForLocation(
        position.latitude,
        position.longitude,
      );
    } catch (e) {
      throw Exception('Failed to get safety score for current location: $e');
    }
  }

  // Get safety score for specific coordinates
  static Future<SafetyScore> getSafetyScoreForLocation(
    double latitude,
    double longitude, {
    double radius = 800.0,
  }) async {
    try {
      final response = await SafetyApiService.get(
        '/combined_data/?latitude=$latitude&longitude=$longitude&radius=$radius',
      );
      return SafetyScore.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get safety score for location: $e');
    }
  }

  // Get safety score for address (geocoding)
  static Future<SafetyScore> getSafetyScoreForAddress(
    String address, {
    double radius = 800.0,
  }) async {
    try {
      final response = await SafetyApiService.get(
        '/combined_data/?address=${Uri.encodeComponent(address)}&radius=$radius',
      );
      return SafetyScore.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get safety score for address: $e');
    }
  }

  // Submit feedback for a location
  static Future<Map<String, dynamic>> submitFeedback({
    required double latitude,
    required double longitude,
    required int rating,
    String? locationName,
    String placeType = 'general',
    String region = 'Unknown',
    String comment = '',
  }) async {
    try {
      final response = await SafetyApiService.post(
        '/feedback/',
        {
          'latitude': latitude,
          'longitude': longitude,
          'rating': rating,
          'location_name': locationName ?? '',
          'place_type': placeType,
          'region': region,
          'comment': comment,
        },
        requireAuth: false,
      );
      return response;
    } catch (e) {
      throw Exception('Failed to submit feedback: $e');
    }
  }

  // Get feedback list
  static Future<Map<String, dynamic>> getFeedbackList() async {
    try {
      final response = await SafetyApiService.get(
        '/feedback/list/',
      );
      return response;
    } catch (e) {
      throw Exception('Failed to get feedback list: $e');
    }
  }

  // Get location feedback summary
  static Future<Map<String, dynamic>> getLocationFeedbackSummary(
    double latitude,
    double longitude, {
    double radius = 100.0,
  }) async {
    try {
      final response = await SafetyApiService.get(
        '/location-feedback-summary/?latitude=$latitude&longitude=$longitude&radius=$radius',
      );
      return response;
    } catch (e) {
      throw Exception('Failed to get location feedback summary: $e');
    }
  }

  // Get cached safety data
  static Future<Map<String, dynamic>> getCachedSafetyData(
    double latitude,
    double longitude, {
    double radius = 800.0,
  }) async {
    try {
      final response = await SafetyApiService.get(
        '/cached-safety-data/?latitude=$latitude&longitude=$longitude&radius=$radius',
      );
      return response;
    } catch (e) {
      throw Exception('Failed to get cached safety data: $e');
    }
  }

  // Upload safety data (legacy method for compatibility)
  static Future<Map<String, dynamic>> uploadSafetyData(SafetyDataUploadRequest request) async {
    try {
      final response = await SafetyApiService.post(
        '/safety/upload/',
        request.toJson(),
      );
      return response;
    } catch (e) {
      throw Exception('Failed to upload safety data: $e');
    }
  }
}
