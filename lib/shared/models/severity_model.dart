import 'dart:convert';
// import 'complaint_model.dart';

/// Severity Level Enum
///
/// Represents categorized severity classification
/// derived from numeric severity score.
enum CivicSeverityLevel {
  low,
  medium,
  high,
  critical,
}

/// Civic Severity Model
///
/// Represents structured severity intelligence:
/// - Raw AI damage score
/// - Contextual weights
/// - Final computed severity score
/// - Derived severity level
/// - Transparent breakdown (for explainability)
///
/// This is the core innovation layer of Civilian.
class SeverityModel {
  final double damageScore;          // From CV model
  final double trafficWeight;        // Based on traffic density
  final double sensitiveZoneWeight;  // School/Hospital proximity
  final double urgencyWeight;        // NLP urgency intensity

  final double finalScore;
  final CivicSeverityLevel level;

  const SeverityModel({
    required this.damageScore,
    required this.trafficWeight,
    required this.sensitiveZoneWeight,
    required this.urgencyWeight,
    required this.finalScore,
    required this.level,
  });

  /*
  |--------------------------------------------------------------------------
  | FACTORY: COMPUTE SEVERITY
  |--------------------------------------------------------------------------
  */

  factory SeverityModel.compute({
    required double damageScore,
    required double trafficWeight,
    required double sensitiveZoneWeight,
    required double urgencyWeight,
  }) {
    // Weighted scoring logic (transparent & explainable)
    final double computedScore =
        (damageScore * 0.4) +
        (trafficWeight * 0.2) +
        (sensitiveZoneWeight * 0.2) +
        (urgencyWeight * 0.2);

    final CivicSeverityLevel computedLevel =
        _determineLevel(computedScore);

    return SeverityModel(
      damageScore: damageScore,
      trafficWeight: trafficWeight,
      sensitiveZoneWeight: sensitiveZoneWeight,
      urgencyWeight: urgencyWeight,
      finalScore: computedScore,
      level: computedLevel,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SEVERITY LEVEL MAPPING
  |--------------------------------------------------------------------------
  */

  static CivicSeverityLevel _determineLevel(double score) {
    if (score >= 8) return CivicSeverityLevel.critical;
    if (score >= 6) return CivicSeverityLevel.high;
    if (score >= 4) return CivicSeverityLevel.medium;
    return CivicSeverityLevel.low;
  }

  /*
  |--------------------------------------------------------------------------
  | HELPER METHODS
  |--------------------------------------------------------------------------
  */

  bool get isHighRisk =>
      level == CivicSeverityLevel.high ||
      level == CivicSeverityLevel.critical;

  /*
  |--------------------------------------------------------------------------
  | JSON SERIALIZATION
  |--------------------------------------------------------------------------
  */

  factory SeverityModel.fromJson(Map<String, dynamic> json) {
    return SeverityModel(
      damageScore: (json['damageScore'] as num).toDouble(),
      trafficWeight: (json['trafficWeight'] as num).toDouble(),
      sensitiveZoneWeight:
          (json['sensitiveZoneWeight'] as num).toDouble(),
      urgencyWeight: (json['urgencyWeight'] as num).toDouble(),
      finalScore: (json['finalScore'] as num).toDouble(),
      level: CivicSeverityLevel.values.byName(json['level']),
    );
  }

  Map<String, dynamic> toJson() => {
        'damageScore': damageScore,
        'trafficWeight': trafficWeight,
        'sensitiveZoneWeight': sensitiveZoneWeight,
        'urgencyWeight': urgencyWeight,
        'finalScore': finalScore,
        'level': level.name,
      };

  /*
  |--------------------------------------------------------------------------
  | EXPLAINABILITY MAP
  |--------------------------------------------------------------------------
  */

  Map<String, double> breakdown() {
    return {
      "Damage Score (40%)": damageScore * 0.4,
      "Traffic Weight (20%)": trafficWeight * 0.2,
      "Sensitive Zone (20%)": sensitiveZoneWeight * 0.2,
      "Urgency Weight (20%)": urgencyWeight * 0.2,
    };
  }

  @override
  String toString() => jsonEncode(toJson());
}