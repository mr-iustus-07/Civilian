enum SeverityLevel {
  low,
  medium,
  high,
  critical,
}

/// Breakdown model for explainability
class SeverityBreakdown {
  final double damageComponent;
  final double trafficComponent;
  final double zoneComponent;
  final double recurrenceComponent;
  final double weatherModifier;
  final double finalScore;
  final SeverityLevel level;

  const SeverityBreakdown({
    required this.damageComponent,
    required this.trafficComponent,
    required this.zoneComponent,
    required this.recurrenceComponent,
    required this.weatherModifier,
    required this.finalScore,
    required this.level,
  });
}

class SeverityCalculator {
  SeverityCalculator._();

  /*
  |--------------------------------------------------------------------------
  | WEIGHT CONFIGURATION
  |--------------------------------------------------------------------------
  | These can be tuned dynamically later
  */

  static const double damageWeight = 0.40;
  static const double trafficWeight = 0.20;
  static const double sensitiveZoneWeight = 0.20;
  static const double recurrenceWeight = 0.20;

  /*
  |--------------------------------------------------------------------------
  | MAIN SEVERITY COMPUTATION
  |--------------------------------------------------------------------------
  */

  static SeverityBreakdown calculate({
    required double damageScore,       // 0–10 (from CV model)
    required double trafficDensity,    // 0–10 (traffic intensity)
    required bool nearSensitiveZone,   // school/hospital?
    required int pastOccurrences,      // recurrence frequency
    required bool extremeWeather,      // heavy rain/flood?
  }) {
    // Normalize recurrence (log scaling to avoid explosion)
    final recurrenceNormalized =
        (pastOccurrences <= 0)
            ? 0
            : (pastOccurrences > 10 ? 10 : pastOccurrences)
                .toDouble();

    // Convert boolean to numeric impact
    final zoneImpact = nearSensitiveZone ? 10.0 : 0.0;

    // Weighted components
    final damageComponent = damageScore * damageWeight;
    final trafficComponent = trafficDensity * trafficWeight;
    final zoneComponent = zoneImpact * sensitiveZoneWeight;
    final recurrenceComponent =
        recurrenceNormalized * recurrenceWeight;

    double baseScore = damageComponent +
        trafficComponent +
        zoneComponent +
        recurrenceComponent;

    // Weather modifier (increase risk during extreme weather)
    double weatherModifier = 0;
    if (extremeWeather) {
      weatherModifier = baseScore * 0.10; // 10% risk boost
      baseScore += weatherModifier;
    }

    final finalScore = baseScore.clamp(0.0, 10.0);

    return SeverityBreakdown(
      damageComponent: damageComponent,
      trafficComponent: trafficComponent,
      zoneComponent: zoneComponent,
      recurrenceComponent: recurrenceComponent,
      weatherModifier: weatherModifier,
      finalScore: finalScore,
      level: _classify(finalScore),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | CLASSIFICATION LOGIC
  |--------------------------------------------------------------------------
  */

  static SeverityLevel _classify(double score) {
    if (score < 3) return SeverityLevel.low;
    if (score < 6) return SeverityLevel.medium;
    if (score < 8.5) return SeverityLevel.high;
    return SeverityLevel.critical;
  }
}