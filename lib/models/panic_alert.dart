import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'panic_alert.g.dart';

@JsonSerializable()
class PanicAlert {
  final int id;
  final User user;
  final String alertType;
  final String status;
  final String severity;
  final double latitude;
  final double longitude;
  final String? address;
  final String? message;
  final String triggeredAt;
  final String? acknowledgedAt;
  final String? resolvedAt;
  final String? acknowledgedBy;
  final String? responseNotes;

  PanicAlert({
    required this.id,
    required this.user,
    required this.alertType,
    required this.status,
    required this.severity,
    required this.latitude,
    required this.longitude,
    this.address,
    this.message,
    required this.triggeredAt,
    this.acknowledgedAt,
    this.resolvedAt,
    this.acknowledgedBy,
    this.responseNotes,
  });

  factory PanicAlert.fromJson(Map<String, dynamic> json) => _$PanicAlertFromJson(json);
  Map<String, dynamic> toJson() => _$PanicAlertToJson(this);
}

@JsonSerializable()
class CreatePanicAlertRequest {
  final String alertType;
  final double latitude;
  final double longitude;
  final String? address;
  final String? message;
  final String severity;

  CreatePanicAlertRequest({
    required this.alertType,
    required this.latitude,
    required this.longitude,
    this.address,
    this.message,
    required this.severity,
  });

  factory CreatePanicAlertRequest.fromJson(Map<String, dynamic> json) => _$CreatePanicAlertRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CreatePanicAlertRequestToJson(this);
}
