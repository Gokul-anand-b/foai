import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'emergency_contact.g.dart';

@JsonSerializable()
class EmergencyContact {
  final int id;
  final User user;
  final String name;
  final String phoneNumber;
  final String? email;
  final String relationship;
  final int priority;
  final bool isPrimary;
  final bool isActive;
  final String? notes;
  final String createdAt;
  final String updatedAt;

  EmergencyContact({
    required this.id,
    required this.user,
    required this.name,
    required this.phoneNumber,
    this.email,
    required this.relationship,
    required this.priority,
    required this.isPrimary,
    required this.isActive,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) => _$EmergencyContactFromJson(json);
  Map<String, dynamic> toJson() => _$EmergencyContactToJson(this);
}

@JsonSerializable()
class TravelCompanion {
  final int id;
  final User user;
  final String name;
  final String phoneNumber;
  final String? email;
  final String relationship;
  final double? currentLatitude;
  final double? currentLongitude;
  final String? lastLocationUpdate;
  final bool isTravelingWithUser;
  final String? travelStartDate;
  final String? travelEndDate;
  final String? notes;
  final String createdAt;
  final String updatedAt;

  TravelCompanion({
    required this.id,
    required this.user,
    required this.name,
    required this.phoneNumber,
    this.email,
    required this.relationship,
    this.currentLatitude,
    this.currentLongitude,
    this.lastLocationUpdate,
    required this.isTravelingWithUser,
    this.travelStartDate,
    this.travelEndDate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TravelCompanion.fromJson(Map<String, dynamic> json) => _$TravelCompanionFromJson(json);
  Map<String, dynamic> toJson() => _$TravelCompanionToJson(this);
}

@JsonSerializable()
class CreateEmergencyContactRequest {
  final String name;
  final String phoneNumber;
  final String? email;
  final String relationship;
  final int priority;
  final bool isPrimary;
  final String? notes;

  CreateEmergencyContactRequest({
    required this.name,
    required this.phoneNumber,
    this.email,
    required this.relationship,
    required this.priority,
    required this.isPrimary,
    this.notes,
  });

  factory CreateEmergencyContactRequest.fromJson(Map<String, dynamic> json) => _$CreateEmergencyContactRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateEmergencyContactRequestToJson(this);
}

@JsonSerializable()
class CreateTravelCompanionRequest {
  final String name;
  final String phoneNumber;
  final String? email;
  final String relationship;
  final bool isTravelingWithUser;
  final String? notes;

  CreateTravelCompanionRequest({
    required this.name,
    required this.phoneNumber,
    this.email,
    required this.relationship,
    required this.isTravelingWithUser,
    this.notes,
  });

  factory CreateTravelCompanionRequest.fromJson(Map<String, dynamic> json) => _$CreateTravelCompanionRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreateTravelCompanionRequestToJson(this);
}
