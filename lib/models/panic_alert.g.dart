// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'panic_alert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PanicAlert _$PanicAlertFromJson(Map<String, dynamic> json) => PanicAlert(
  id: (json['id'] as num).toInt(),
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  alertType: json['alertType'] as String,
  status: json['status'] as String,
  severity: json['severity'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] as String?,
  message: json['message'] as String?,
  triggeredAt: json['triggeredAt'] as String,
  acknowledgedAt: json['acknowledgedAt'] as String?,
  resolvedAt: json['resolvedAt'] as String?,
  acknowledgedBy: json['acknowledgedBy'] as String?,
  responseNotes: json['responseNotes'] as String?,
);

Map<String, dynamic> _$PanicAlertToJson(PanicAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'alertType': instance.alertType,
      'status': instance.status,
      'severity': instance.severity,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'address': instance.address,
      'message': instance.message,
      'triggeredAt': instance.triggeredAt,
      'acknowledgedAt': instance.acknowledgedAt,
      'resolvedAt': instance.resolvedAt,
      'acknowledgedBy': instance.acknowledgedBy,
      'responseNotes': instance.responseNotes,
    };

CreatePanicAlertRequest _$CreatePanicAlertRequestFromJson(
  Map<String, dynamic> json,
) => CreatePanicAlertRequest(
  alertType: json['alertType'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] as String?,
  message: json['message'] as String?,
  severity: json['severity'] as String,
);

Map<String, dynamic> _$CreatePanicAlertRequestToJson(
  CreatePanicAlertRequest instance,
) => <String, dynamic>{
  'alertType': instance.alertType,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'address': instance.address,
  'message': instance.message,
  'severity': instance.severity,
};
