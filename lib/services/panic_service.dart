import '../models/panic_alert.dart';
import 'api_service.dart';

class PanicService {
  // Create a panic alert
  static Future<PanicAlert> createPanicAlert(CreatePanicAlertRequest request) async {
    try {
      final response = await ApiService.post(
        '/alerts/panic/',
        request.toJson(),
      );
      return PanicAlert.fromJson(response['alert']);
    } catch (e) {
      throw Exception('Failed to create panic alert: $e');
    }
  }

  // Get user's panic alerts
  static Future<List<PanicAlert>> getUserAlerts() async {
    try {
      final response = await ApiService.get('/alerts/user/');
      final alerts = response['alerts'] as List;
      return alerts.map((alert) => PanicAlert.fromJson(alert)).toList();
    } catch (e) {
      throw Exception('Failed to get alerts: $e');
    }
  }

  // Get alert details
  static Future<PanicAlert> getAlertDetails(int alertId) async {
    try {
      final response = await ApiService.get('/alerts/$alertId/');
      return PanicAlert.fromJson(response);
    } catch (e) {
      throw Exception('Failed to get alert details: $e');
    }
  }

  // Acknowledge alert (for police)
  static Future<PanicAlert> acknowledgeAlert(int alertId, {String? notes}) async {
    try {
      final response = await ApiService.post(
        '/alerts/$alertId/acknowledge/',
        {'notes': notes ?? ''},
      );
      return PanicAlert.fromJson(response['alert']);
    } catch (e) {
      throw Exception('Failed to acknowledge alert: $e');
    }
  }

  // Resolve alert (for police)
  static Future<PanicAlert> resolveAlert(int alertId, {String? notes}) async {
    try {
      final response = await ApiService.post(
        '/alerts/$alertId/resolve/',
        {'notes': notes ?? ''},
      );
      return PanicAlert.fromJson(response['alert']);
    } catch (e) {
      throw Exception('Failed to resolve alert: $e');
    }
  }
}
