// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safety_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SafetyScore _$SafetyScoreFromJson(Map<String, dynamic> json) => SafetyScore(
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  overallScore: (json['overallScore'] as num).toDouble(),
  locationScore: (json['locationScore'] as num).toDouble(),
  behaviorScore: (json['behaviorScore'] as num).toDouble(),
  timeScore: (json['timeScore'] as num).toDouble(),
  lastCalculated: json['lastCalculated'] as String,
  riskFactors:
      (json['riskFactors'] as List<dynamic>).map((e) => e as String).toList(),
  safetyRecommendations:
      (json['safetyRecommendations'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
);

Map<String, dynamic> _$SafetyScoreToJson(SafetyScore instance) =>
    <String, dynamic>{
      'user': instance.user,
      'overallScore': instance.overallScore,
      'locationScore': instance.locationScore,
      'behaviorScore': instance.behaviorScore,
      'timeScore': instance.timeScore,
      'lastCalculated': instance.lastCalculated,
      'riskFactors': instance.riskFactors,
      'safetyRecommendations': instance.safetyRecommendations,
    };

SafetyDataUploadRequest _$SafetyDataUploadRequestFromJson(
  Map<String, dynamic> json,
) => SafetyDataUploadRequest(
  dataType: json['dataType'] as String,
  dataContent: json['dataContent'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$SafetyDataUploadRequestToJson(
  SafetyDataUploadRequest instance,
) => <String, dynamic>{
  'dataType': instance.dataType,
  'dataContent': instance.dataContent,
};
