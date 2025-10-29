class SafetyScore {
  final double overallScore;
  final String safetyColor;
  final LocationInfo locationInfo;
  final Weather? weather;
  final SafetyIndicators safetyIndicators;
  final CrimeStatistics crimeStatistics;
  final UserFeedback userFeedback;
  final Map<String, SafetyFactor> safetyFactorsBreakdown;
  final SafetyRecommendations safetyRecommendations;
  final ProcessingInfo processingInfo;

  SafetyScore({
    required this.overallScore,
    required this.safetyColor,
    required this.locationInfo,
    this.weather,
    required this.safetyIndicators,
    required this.crimeStatistics,
    required this.userFeedback,
    required this.safetyFactorsBreakdown,
    required this.safetyRecommendations,
    required this.processingInfo,
  });

  factory SafetyScore.fromJson(Map<String, dynamic> json) {
    return SafetyScore(
      overallScore: json['overall_safety_score']?.toDouble() ?? 0.0,
      safetyColor: json['safety_color'] ?? 'unknown',
      locationInfo: LocationInfo.fromJson(json['location_info'] ?? {}),
      weather: json['weather'] != null ? Weather.fromJson(json['weather']) : null,
      safetyIndicators: SafetyIndicators.fromJson(json['safety_indicators'] ?? {}),
      crimeStatistics: CrimeStatistics.fromJson(json['crime_statistics'] ?? {}),
      userFeedback: UserFeedback.fromJson(json['user_feedback'] ?? {}),
      safetyFactorsBreakdown: (json['safety_factors_breakdown'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, SafetyFactor.fromJson(value))),
      safetyRecommendations: SafetyRecommendations.fromJson(json['safety_recommendations'] ?? {}),
      processingInfo: ProcessingInfo.fromJson(json['processing_info'] ?? {}),
    );
  }
}

class LocationInfo {
  final Coordinates coordinates;
  final String resolvedAddress;
  final double searchRadiusMeters;

  LocationInfo({
    required this.coordinates,
    required this.resolvedAddress,
    required this.searchRadiusMeters,
  });

  factory LocationInfo.fromJson(Map<String, dynamic> json) {
    return LocationInfo(
      coordinates: Coordinates.fromJson(json['coordinates'] ?? {}),
      resolvedAddress: json['resolved_address'] ?? '',
      searchRadiusMeters: json['search_radius_meters']?.toDouble() ?? 0.0,
    );
  }
}

class Coordinates {
  final double latitude;
  final double longitude;

  Coordinates({
    required this.latitude,
    required this.longitude,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    return Coordinates(
      latitude: json['latitude']?.toDouble() ?? 0.0,
      longitude: json['longitude']?.toDouble() ?? 0.0,
    );
  }
}

class Weather {
  final double? temperature;
  final String? condition;

  Weather({
    this.temperature,
    this.condition,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      temperature: json['temperature']?.toDouble(),
      condition: json['condition'],
    );
  }
}

class SafetyIndicators {
  final int policeNearby;
  final int hospitalsNearby;
  final int streetlights;
  final int sidewalks;
  final int touristPlaces;
  final int openSpaces;
  final int visibilityFactors;
  final int transportFacilities;
  final int securityFactors;

  SafetyIndicators({
    required this.policeNearby,
    required this.hospitalsNearby,
    required this.streetlights,
    required this.sidewalks,
    required this.touristPlaces,
    required this.openSpaces,
    required this.visibilityFactors,
    required this.transportFacilities,
    required this.securityFactors,
  });

  factory SafetyIndicators.fromJson(Map<String, dynamic> json) {
    return SafetyIndicators(
      policeNearby: json['police_nearby'] ?? 0,
      hospitalsNearby: json['hospitals_nearby'] ?? 0,
      streetlights: json['streetlights'] ?? 0,
      sidewalks: json['sidewalks'] ?? 0,
      touristPlaces: json['tourist_places'] ?? 0,
      openSpaces: json['open_spaces'] ?? 0,
      visibilityFactors: json['visibility_factors'] ?? 0,
      transportFacilities: json['transport_facilities'] ?? 0,
      securityFactors: json['security_factors'] ?? 0,
    );
  }
}

class CrimeStatistics {
  final int totalCrimes;
  final int recentCrimes;
  final double crimeRatePerKm2;
  final double safetyScore;
  final String safetyLevel;
  final String topCrimeType;
  final String dataSource;
  final String lastUpdated;

  CrimeStatistics({
    required this.totalCrimes,
    required this.recentCrimes,
    required this.crimeRatePerKm2,
    required this.safetyScore,
    required this.safetyLevel,
    required this.topCrimeType,
    required this.dataSource,
    required this.lastUpdated,
  });

  factory CrimeStatistics.fromJson(Map<String, dynamic> json) {
    return CrimeStatistics(
      totalCrimes: json['total_crimes'] ?? 0,
      recentCrimes: json['recent_crimes'] ?? 0,
      crimeRatePerKm2: json['crime_rate_per_km2']?.toDouble() ?? 0.0,
      safetyScore: json['safety_score']?.toDouble() ?? 0.0,
      safetyLevel: json['safety_level'] ?? 'Unknown',
      topCrimeType: json['top_crime_type'] ?? 'none',
      dataSource: json['data_source'] ?? 'no_data',
      lastUpdated: json['last_updated'] ?? 'N/A',
    );
  }
}

class UserFeedback {
  final double averageRating;
  final int totalFeedbacks;
  final double feedbackScore;
  final List<RecentRating> recentRatings;
  final LocationSpecificAnalysis locationSpecificAnalysis;
  final FeedbackCalculation calculation;

  UserFeedback({
    required this.averageRating,
    required this.totalFeedbacks,
    required this.feedbackScore,
    required this.recentRatings,
    required this.locationSpecificAnalysis,
    required this.calculation,
  });

  factory UserFeedback.fromJson(Map<String, dynamic> json) {
    return UserFeedback(
      averageRating: json['average_rating']?.toDouble() ?? 0.0,
      totalFeedbacks: json['total_feedbacks'] ?? 0,
      feedbackScore: json['feedback_score']?.toDouble() ?? 0.0,
      recentRatings: (json['recent_ratings'] as List<dynamic>? ?? [])
          .map((item) => RecentRating.fromJson(item))
          .toList(),
      locationSpecificAnalysis: LocationSpecificAnalysis.fromJson(json['location_specific_analysis'] ?? {}),
      calculation: FeedbackCalculation.fromJson(json['calculation'] ?? {}),
    );
  }
}

class RecentRating {
  final String locationName;
  final int rating;
  final int distanceM;
  final String placeType;
  final String comment;
  final String createdAt;

  RecentRating({
    required this.locationName,
    required this.rating,
    required this.distanceM,
    required this.placeType,
    required this.comment,
    required this.createdAt,
  });

  factory RecentRating.fromJson(Map<String, dynamic> json) {
    return RecentRating(
      locationName: json['location_name'] ?? '',
      rating: json['rating'] ?? 0,
      distanceM: json['distance_m'] ?? 0,
      placeType: json['place_type'] ?? '',
      comment: json['comment'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}

class LocationSpecificAnalysis {
  final bool hasSufficientFeedback;
  final int feedbackCount;
  final int uniqueUsers;
  final double averageRating;
  final double safetyScoreFromFeedback;
  final String scoringMethod;
  final double aiScoreWeight;
  final double userFeedbackWeight;

  LocationSpecificAnalysis({
    required this.hasSufficientFeedback,
    required this.feedbackCount,
    required this.uniqueUsers,
    required this.averageRating,
    required this.safetyScoreFromFeedback,
    required this.scoringMethod,
    required this.aiScoreWeight,
    required this.userFeedbackWeight,
  });

  factory LocationSpecificAnalysis.fromJson(Map<String, dynamic> json) {
    return LocationSpecificAnalysis(
      hasSufficientFeedback: json['has_sufficient_feedback'] ?? false,
      feedbackCount: json['feedback_count'] ?? 0,
      uniqueUsers: json['unique_users'] ?? 0,
      averageRating: json['average_rating']?.toDouble() ?? 0.0,
      safetyScoreFromFeedback: json['safety_score_from_feedback']?.toDouble() ?? 0.0,
      scoringMethod: json['scoring_method'] ?? '',
      aiScoreWeight: json['ai_score_weight']?.toDouble() ?? 0.0,
      userFeedbackWeight: json['user_feedback_weight']?.toDouble() ?? 0.0,
    );
  }
}

class FeedbackCalculation {
  final double aiSafetyScore;
  final double userFeedbackAvg;
  final int feedbackCount;
  final String formula;
  final double enhancedScore;

  FeedbackCalculation({
    required this.aiSafetyScore,
    required this.userFeedbackAvg,
    required this.feedbackCount,
    required this.formula,
    required this.enhancedScore,
  });

  factory FeedbackCalculation.fromJson(Map<String, dynamic> json) {
    return FeedbackCalculation(
      aiSafetyScore: json['ai_safety_score']?.toDouble() ?? 0.0,
      userFeedbackAvg: json['user_feedback_avg']?.toDouble() ?? 0.0,
      feedbackCount: json['feedback_count'] ?? 0,
      formula: json['formula'] ?? '',
      enhancedScore: json['enhanced_score']?.toDouble() ?? 0.0,
    );
  }
}

class SafetyFactor {
  final double score;
  final int count;
  final String description;
  final String dataSource;

  SafetyFactor({
    required this.score,
    required this.count,
    required this.description,
    required this.dataSource,
  });

  factory SafetyFactor.fromJson(Map<String, dynamic> json) {
    return SafetyFactor(
      score: json['score']?.toDouble() ?? 0.0,
      count: json['count'] ?? 0,
      description: json['description'] ?? '',
      dataSource: json['data_source'] ?? '',
    );
  }
}

class SafetyRecommendations {
  final List<SafePlace> nearbySafePlaces;
  final int totalRecommendations;

  SafetyRecommendations({
    required this.nearbySafePlaces,
    required this.totalRecommendations,
  });

  factory SafetyRecommendations.fromJson(Map<String, dynamic> json) {
    return SafetyRecommendations(
      nearbySafePlaces: (json['nearby_safe_places'] as List<dynamic>? ?? [])
          .map((item) => SafePlace.fromJson(item))
          .toList(),
      totalRecommendations: json['total_recommendations'] ?? 0,
    );
  }
}

class SafePlace {
  final String name;
  final String type;
  final String safetyLevel;
  final int distanceM;
  final String description;
  final String recommendation;

  SafePlace({
    required this.name,
    required this.type,
    required this.safetyLevel,
    required this.distanceM,
    required this.description,
    required this.recommendation,
  });

  factory SafePlace.fromJson(Map<String, dynamic> json) {
    return SafePlace(
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      safetyLevel: json['safety_level'] ?? '',
      distanceM: json['distance_m'] ?? 0,
      description: json['description'] ?? '',
      recommendation: json['recommendation'] ?? '',
    );
  }
}

class ProcessingInfo {
  final bool geocodingUsed;
  final String coordinateSource;
  final int totalPlacesFound;
  final int userFeedbacksAnalyzed;
  final Map<String, String> dataSources;
  final String cacheStatus;

  ProcessingInfo({
    required this.geocodingUsed,
    required this.coordinateSource,
    required this.totalPlacesFound,
    required this.userFeedbacksAnalyzed,
    required this.dataSources,
    required this.cacheStatus,
  });

  factory ProcessingInfo.fromJson(Map<String, dynamic> json) {
    return ProcessingInfo(
      geocodingUsed: json['geocoding_used'] ?? false,
      coordinateSource: json['coordinate_source'] ?? '',
      totalPlacesFound: json['total_places_found'] ?? 0,
      userFeedbacksAnalyzed: json['user_feedbacks_analyzed'] ?? 0,
      dataSources: Map<String, String>.from(json['data_sources'] ?? {}),
      cacheStatus: json['cache_status'] ?? '',
    );
  }
}

class SafetyDataUploadRequest {
  final String dataType;
  final Map<String, dynamic>? dataContent;

  SafetyDataUploadRequest({
    required this.dataType,
    this.dataContent,
  });

  Map<String, dynamic> toJson() {
    return {
      'dataType': dataType,
      'dataContent': dataContent,
    };
  }
}