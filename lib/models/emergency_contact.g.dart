// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emergency_contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmergencyContact _$EmergencyContactFromJson(Map<String, dynamic> json) =>
    EmergencyContact(
      id: (json['id'] as num).toInt(),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String?,
      relationship: json['relationship'] as String,
      priority: (json['priority'] as num).toInt(),
      isPrimary: json['isPrimary'] as bool,
      isActive: json['isActive'] as bool,
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$EmergencyContactToJson(EmergencyContact instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'relationship': instance.relationship,
      'priority': instance.priority,
      'isPrimary': instance.isPrimary,
      'isActive': instance.isActive,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

TravelCompanion _$TravelCompanionFromJson(Map<String, dynamic> json) =>
    TravelCompanion(
      id: (json['id'] as num).toInt(),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String?,
      relationship: json['relationship'] as String,
      currentLatitude: (json['currentLatitude'] as num?)?.toDouble(),
      currentLongitude: (json['currentLongitude'] as num?)?.toDouble(),
      lastLocationUpdate: json['lastLocationUpdate'] as String?,
      isTravelingWithUser: json['isTravelingWithUser'] as bool,
      travelStartDate: json['travelStartDate'] as String?,
      travelEndDate: json['travelEndDate'] as String?,
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
    );

Map<String, dynamic> _$TravelCompanionToJson(TravelCompanion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'name': instance.name,
      'phoneNumber': instance.phoneNumber,
      'email': instance.email,
      'relationship': instance.relationship,
      'currentLatitude': instance.currentLatitude,
      'currentLongitude': instance.currentLongitude,
      'lastLocationUpdate': instance.lastLocationUpdate,
      'isTravelingWithUser': instance.isTravelingWithUser,
      'travelStartDate': instance.travelStartDate,
      'travelEndDate': instance.travelEndDate,
      'notes': instance.notes,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

CreateEmergencyContactRequest _$CreateEmergencyContactRequestFromJson(
  Map<String, dynamic> json,
) => CreateEmergencyContactRequest(
  name: json['name'] as String,
  phoneNumber: json['phoneNumber'] as String,
  email: json['email'] as String?,
  relationship: json['relationship'] as String,
  priority: (json['priority'] as num).toInt(),
  isPrimary: json['isPrimary'] as bool,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$CreateEmergencyContactRequestToJson(
  CreateEmergencyContactRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'relationship': instance.relationship,
  'priority': instance.priority,
  'isPrimary': instance.isPrimary,
  'notes': instance.notes,
};

CreateTravelCompanionRequest _$CreateTravelCompanionRequestFromJson(
  Map<String, dynamic> json,
) => CreateTravelCompanionRequest(
  name: json['name'] as String,
  phoneNumber: json['phoneNumber'] as String,
  email: json['email'] as String?,
  relationship: json['relationship'] as String,
  isTravelingWithUser: json['isTravelingWithUser'] as bool,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$CreateTravelCompanionRequestToJson(
  CreateTravelCompanionRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'relationship': instance.relationship,
  'isTravelingWithUser': instance.isTravelingWithUser,
  'notes': instance.notes,
};
