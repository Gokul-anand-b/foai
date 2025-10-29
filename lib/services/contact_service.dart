import '../models/emergency_contact.dart';
import 'api_service.dart';

class ContactService {
  // Get emergency contacts
  static Future<List<EmergencyContact>> getEmergencyContacts() async {
    try {
      final response = await ApiService.get('/contacts/emergency/');
      final contacts = response['results'] as List;
      return contacts.map((contact) => EmergencyContact.fromJson(contact)).toList();
    } catch (e) {
      throw Exception('Failed to get emergency contacts: $e');
    }
  }

  // Create emergency contact
  static Future<EmergencyContact> createEmergencyContact(CreateEmergencyContactRequest request) async {
    try {
      final response = await ApiService.post(
        '/contacts/emergency/',
        request.toJson(),
      );
      return EmergencyContact.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create emergency contact: $e');
    }
  }

  // Update emergency contact
  static Future<EmergencyContact> updateEmergencyContact(int contactId, Map<String, dynamic> data) async {
    try {
      final response = await ApiService.put('/contacts/emergency/$contactId/', data);
      return EmergencyContact.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update emergency contact: $e');
    }
  }

  // Delete emergency contact
  static Future<void> deleteEmergencyContact(int contactId) async {
    try {
      await ApiService.delete('/contacts/emergency/$contactId/');
    } catch (e) {
      throw Exception('Failed to delete emergency contact: $e');
    }
  }

  // Get travel companions
  static Future<List<TravelCompanion>> getTravelCompanions() async {
    try {
      final response = await ApiService.get('/contacts/companions/');
      final companions = response['results'] as List;
      return companions.map((companion) => TravelCompanion.fromJson(companion)).toList();
    } catch (e) {
      throw Exception('Failed to get travel companions: $e');
    }
  }

  // Create travel companion
  static Future<TravelCompanion> createTravelCompanion(CreateTravelCompanionRequest request) async {
    try {
      final response = await ApiService.post(
        '/contacts/companions/',
        request.toJson(),
      );
      return TravelCompanion.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create travel companion: $e');
    }
  }

  // Update travel companion location
  static Future<TravelCompanion> updateCompanionLocation(int companionId, double latitude, double longitude) async {
    try {
      final response = await ApiService.post(
        '/contacts/companions/$companionId/location/',
        {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      return TravelCompanion.fromJson(response['companion']);
    } catch (e) {
      throw Exception('Failed to update companion location: $e');
    }
  }

  // Get contacts summary
  static Future<Map<String, dynamic>> getContactsSummary() async {
    try {
      final response = await ApiService.get('/contacts/summary/');
      return response;
    } catch (e) {
      throw Exception('Failed to get contacts summary: $e');
    }
  }

  // Search contacts
  static Future<Map<String, dynamic>> searchContacts(String query) async {
    try {
      final response = await ApiService.get('/contacts/search/?q=$query');
      return response;
    } catch (e) {
      throw Exception('Failed to search contacts: $e');
    }
  }
}
