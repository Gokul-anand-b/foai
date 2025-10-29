class EmergencyService {
  final String name;
  final String type; // 'police', 'hospital', 'fire_station'
  final double latitude;
  final double longitude;
  final String? phoneNumber;
  final String? address;
  final double distance; // in meters
  final bool isOpen24Hours;
  final List<String> services;

  EmergencyService({
    required this.name,
    required this.type,
    required this.latitude,
    required this.longitude,
    this.phoneNumber,
    this.address,
    required this.distance,
    this.isOpen24Hours = false,
    this.services = const [],
  });

  factory EmergencyService.fromJson(Map<String, dynamic> json) {
    return EmergencyService(
      name: json['name'] ?? 'Unknown',
      type: json['type'] ?? 'unknown',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
      phoneNumber: json['phone_number'],
      address: json['address'],
      distance: (json['distance'] ?? 0.0).toDouble(),
      isOpen24Hours: json['is_open_24_hours'] ?? false,
      services: List<String>.from(json['services'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type,
      'latitude': latitude,
      'longitude': longitude,
      'phone_number': phoneNumber,
      'address': address,
      'distance': distance,
      'is_open_24_hours': isOpen24Hours,
      'services': services,
    };
  }
}

class NearbyServicesResponse {
  final List<EmergencyService> policeStations;
  final List<EmergencyService> hospitals;
  final List<EmergencyService> fireStations;
  final String userLocation;
  final double userLatitude;
  final double userLongitude;

  NearbyServicesResponse({
    required this.policeStations,
    required this.hospitals,
    required this.fireStations,
    required this.userLocation,
    required this.userLatitude,
    required this.userLongitude,
  });

  factory NearbyServicesResponse.fromJson(Map<String, dynamic> json) {
    return NearbyServicesResponse(
      policeStations: (json['police_stations'] as List<dynamic>? ?? [])
          .map((e) => EmergencyService.fromJson(e))
          .toList(),
      hospitals: (json['hospitals'] as List<dynamic>? ?? [])
          .map((e) => EmergencyService.fromJson(e))
          .toList(),
      fireStations: (json['fire_stations'] as List<dynamic>? ?? [])
          .map((e) => EmergencyService.fromJson(e))
          .toList(),
      userLocation: json['user_location'] ?? '',
      userLatitude: (json['user_latitude'] ?? 0.0).toDouble(),
      userLongitude: (json['user_longitude'] ?? 0.0).toDouble(),
    );
  }
}
