import 'dart:convert';

/// Complaint Status Enum
enum ComplaintStatus {
  submitted,
  analyzing,
  assigned,
  inProgress,
  resolved,
  rejected,
}

/// Severity Level Enum
enum SeverityLevel {
  low,
  medium,
  high,
  critical,
}

/// Complaint Model
///
/// Represents full complaint lifecycle including:
/// - User input
/// - AI analysis
/// - Severity scoring
/// - Department routing
/// - SLA tracking
/// - Resolution state
class ComplaintModel {
  final String id;

  // User Input
  final String description;
  final String? imageUrl;
  final double latitude;
  final double longitude;
  final DateTime createdAt;

  // AI Analysis
  final String category;
  final double aiConfidence;
  final double damageScore;

  // Severity Engine
  final double severityScore;
  final SeverityLevel severityLevel;

  // Routing
  final String assignedDepartment;
  final DateTime? slaDeadline;

  // Status
  final ComplaintStatus status;
  final DateTime? resolvedAt;

  ComplaintModel({
    required this.id,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    required this.category,
    required this.aiConfidence,
    required this.damageScore,
    required this.severityScore,
    required this.severityLevel,
    required this.assignedDepartment,
    required this.status,
    this.imageUrl,
    this.slaDeadline,
    this.resolvedAt,
  });

  /*
  |--------------------------------------------------------------------------
  | COPY WITH (Immutable update pattern)
  |--------------------------------------------------------------------------
  */

  ComplaintModel copyWith({
    String? id,
    String? description,
    String? imageUrl,
    double? latitude,
    double? longitude,
    DateTime? createdAt,
    String? category,
    double? aiConfidence,
    double? damageScore,
    double? severityScore,
    SeverityLevel? severityLevel,
    String? assignedDepartment,
    DateTime? slaDeadline,
    ComplaintStatus? status,
    DateTime? resolvedAt,
  }) {
    return ComplaintModel(
      id: id ?? this.id,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
      aiConfidence: aiConfidence ?? this.aiConfidence,
      damageScore: damageScore ?? this.damageScore,
      severityScore: severityScore ?? this.severityScore,
      severityLevel: severityLevel ?? this.severityLevel,
      assignedDepartment:
          assignedDepartment ?? this.assignedDepartment,
      slaDeadline: slaDeadline ?? this.slaDeadline,
      status: status ?? this.status,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | JSON SERIALIZATION
  |--------------------------------------------------------------------------
  */

  factory ComplaintModel.fromJson(Map<String, dynamic> json) {
    return ComplaintModel(
      id: json['id'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      createdAt: DateTime.parse(json['createdAt']),
      category: json['category'],
      aiConfidence: (json['aiConfidence'] as num).toDouble(),
      damageScore: (json['damageScore'] as num).toDouble(),
      severityScore: (json['severityScore'] as num).toDouble(),
      severityLevel:
          SeverityLevel.values.byName(json['severityLevel']),
      assignedDepartment: json['assignedDepartment'],
      slaDeadline: json['slaDeadline'] != null
          ? DateTime.parse(json['slaDeadline'])
          : null,
      status: ComplaintStatus.values.byName(json['status']),
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toIso8601String(),
      'category': category,
      'aiConfidence': aiConfidence,
      'damageScore': damageScore,
      'severityScore': severityScore,
      'severityLevel': severityLevel.name,
      'assignedDepartment': assignedDepartment,
      'slaDeadline': slaDeadline?.toIso8601String(),
      'status': status.name,
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  /*
  |--------------------------------------------------------------------------
  | UTILITY HELPERS
  |--------------------------------------------------------------------------
  */

  bool get isOverdue {
    if (slaDeadline == null) return false;
    return DateTime.now().isAfter(slaDeadline!) &&
        status != ComplaintStatus.resolved;
  }

  bool get isHighSeverity =>
      severityLevel == SeverityLevel.high ||
      severityLevel == SeverityLevel.critical;

  @override
  String toString() => jsonEncode(toJson());
}