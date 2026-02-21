import 'dart:convert';

/// Department Category Enum
enum DepartmentCategory {
  roads,
  sanitation,
  waterSupply,
  electricity,
  health,
  municipalAdmin,
}

/// SLA Policy Model
class SlaPolicy {
  final int lowPriorityHours;
  final int mediumPriorityHours;
  final int highPriorityHours;
  final int criticalPriorityHours;

  const SlaPolicy({
    required this.lowPriorityHours,
    required this.mediumPriorityHours,
    required this.highPriorityHours,
    required this.criticalPriorityHours,
  });

  Map<String, dynamic> toJson() => {
        'lowPriorityHours': lowPriorityHours,
        'mediumPriorityHours': mediumPriorityHours,
        'highPriorityHours': highPriorityHours,
        'criticalPriorityHours': criticalPriorityHours,
      };

  factory SlaPolicy.fromJson(Map<String, dynamic> json) {
    return SlaPolicy(
      lowPriorityHours: json['lowPriorityHours'],
      mediumPriorityHours: json['mediumPriorityHours'],
      highPriorityHours: json['highPriorityHours'],
      criticalPriorityHours: json['criticalPriorityHours'],
    );
  }
}

/// Department Model
///
/// Represents governance unit handling civic issues.
///
/// Supports:
/// - SLA policy definition
/// - Performance tracking
/// - Escalation logic
/// - Analytics compatibility
class DepartmentModel {
  final String id;
  final String name;
  final DepartmentCategory category;

  // SLA configuration
  final SlaPolicy slaPolicy;

  // Performance metrics
  final double averageResolutionHours;
  final int totalCasesHandled;
  final int pendingCases;

  // Escalation
  final String escalationAuthority;
  final bool autoEscalationEnabled;

  DepartmentModel({
    required this.id,
    required this.name,
    required this.category,
    required this.slaPolicy,
    required this.averageResolutionHours,
    required this.totalCasesHandled,
    required this.pendingCases,
    required this.escalationAuthority,
    required this.autoEscalationEnabled,
  });

  /*
  |--------------------------------------------------------------------------
  | COPY WITH
  |--------------------------------------------------------------------------
  */

  DepartmentModel copyWith({
    String? id,
    String? name,
    DepartmentCategory? category,
    SlaPolicy? slaPolicy,
    double? averageResolutionHours,
    int? totalCasesHandled,
    int? pendingCases,
    String? escalationAuthority,
    bool? autoEscalationEnabled,
  }) {
    return DepartmentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      slaPolicy: slaPolicy ?? this.slaPolicy,
      averageResolutionHours:
          averageResolutionHours ?? this.averageResolutionHours,
      totalCasesHandled:
          totalCasesHandled ?? this.totalCasesHandled,
      pendingCases: pendingCases ?? this.pendingCases,
      escalationAuthority:
          escalationAuthority ?? this.escalationAuthority,
      autoEscalationEnabled:
          autoEscalationEnabled ?? this.autoEscalationEnabled,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | COMPUTED METRICS
  |--------------------------------------------------------------------------
  */

  /// Simple department efficiency score
  double get efficiencyScore {
    if (totalCasesHandled == 0) return 0;
    final completionRate =
        (totalCasesHandled - pendingCases) / totalCasesHandled;

    final speedFactor =
        averageResolutionHours == 0 ? 1 : 1 / averageResolutionHours;

    return (completionRate * 0.6) + (speedFactor * 0.4);
  }

  /*
  |--------------------------------------------------------------------------
  | JSON SERIALIZATION
  |--------------------------------------------------------------------------
  */

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(
      id: json['id'],
      name: json['name'],
      category:
          DepartmentCategory.values.byName(json['category']),
      slaPolicy: SlaPolicy.fromJson(json['slaPolicy']),
      averageResolutionHours:
          (json['averageResolutionHours'] as num).toDouble(),
      totalCasesHandled: json['totalCasesHandled'],
      pendingCases: json['pendingCases'],
      escalationAuthority: json['escalationAuthority'],
      autoEscalationEnabled: json['autoEscalationEnabled'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'slaPolicy': slaPolicy.toJson(),
        'averageResolutionHours': averageResolutionHours,
        'totalCasesHandled': totalCasesHandled,
        'pendingCases': pendingCases,
        'escalationAuthority': escalationAuthority,
        'autoEscalationEnabled': autoEscalationEnabled,
      };

  @override
  String toString() => jsonEncode(toJson());
}