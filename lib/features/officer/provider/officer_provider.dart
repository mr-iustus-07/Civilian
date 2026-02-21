import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/complaint_model.dart';

/// Officer Dashboard State
///
/// Holds:
/// - Complaints list
/// - KPI metrics
/// - SLA compliance
/// - Analytics data
/// - Risk clusters
/// - Loading & error states
class OfficerState {
  final List<ComplaintModel> complaints;

  final int totalComplaints;
  final int highSeverityCount;
  final double slaComplianceRate;
  final double averageResolutionHours;

  final Map<String, int> categoryDistribution;
  final Map<String, double> departmentPerformance;

  final bool isLoading;
  final String? errorMessage;

  const OfficerState({
    this.complaints = const [],
    this.totalComplaints = 0,
    this.highSeverityCount = 0,
    this.slaComplianceRate = 0,
    this.averageResolutionHours = 0,
    this.categoryDistribution = const {},
    this.departmentPerformance = const {},
    this.isLoading = false,
    this.errorMessage,
  });

  OfficerState copyWith({
    List<ComplaintModel>? complaints,
    int? totalComplaints,
    int? highSeverityCount,
    double? slaComplianceRate,
    double? averageResolutionHours,
    Map<String, int>? categoryDistribution,
    Map<String, double>? departmentPerformance,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OfficerState(
      complaints: complaints ?? this.complaints,
      totalComplaints: totalComplaints ?? this.totalComplaints,
      highSeverityCount:
          highSeverityCount ?? this.highSeverityCount,
      slaComplianceRate:
          slaComplianceRate ?? this.slaComplianceRate,
      averageResolutionHours:
          averageResolutionHours ?? this.averageResolutionHours,
      categoryDistribution:
          categoryDistribution ?? this.categoryDistribution,
      departmentPerformance:
          departmentPerformance ?? this.departmentPerformance,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// Officer Notifier
///
/// Responsibilities:
/// - Fetch complaints
/// - Calculate KPIs
/// - Compute analytics
/// - Simulate SLA compliance
/// - Prepare heatmap data (later integration)
class OfficerNotifier extends StateNotifier<OfficerState> {
  OfficerNotifier() : super(const OfficerState());

  /*
  |--------------------------------------------------------------------------
  | FETCH DASHBOARD DATA
  |--------------------------------------------------------------------------
  */

  Future<void> fetchDashboardData() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      // Simulated backend delay
      await Future.delayed(const Duration(seconds: 2));

      final mockComplaints = _generateMockComplaints();

      final total = mockComplaints.length;

      final highSeverity = mockComplaints
          .where((c) =>
              c.severityLevel == SeverityLevel.high ||
              c.severityLevel == SeverityLevel.critical)
          .length;

      final slaCompliance = 0.82; // Simulated %

      final avgResolution = 18.5; // Simulated hrs

      final categoryMap = <String, int>{};
      for (var c in mockComplaints) {
        categoryMap[c.category] =
            (categoryMap[c.category] ?? 0) + 1;
      }

      final departmentPerformance = {
        "Roads Dept": 0.82,
        "Electricity Dept": 0.91,
        "Sanitation Dept": 0.74,
      };

      state = state.copyWith(
        complaints: mockComplaints,
        totalComplaints: total,
        highSeverityCount: highSeverity,
        slaComplianceRate: slaCompliance,
        averageResolutionHours: avgResolution,
        categoryDistribution: categoryMap,
        departmentPerformance: departmentPerformance,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /*
  |--------------------------------------------------------------------------
  | MOCK DATA GENERATION (Replace with API Later)
  |--------------------------------------------------------------------------
  */

  List<ComplaintModel> _generateMockComplaints() {
    return [
      ComplaintModel(
        id: "1",
        description: "Major pothole near hospital",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "road",
        aiConfidence: 0.94,
        damageScore: 8,
        severityScore: 8.7,
        severityLevel: SeverityLevel.high,
        assignedDepartment: "Roads Dept",
        status: ComplaintStatus.inProgress,
        slaDeadline:
            DateTime.now().add(const Duration(hours: 12)),
      ),
      ComplaintModel(
        id: "2",
        description: "Garbage accumulation near market",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "sanitation",
        aiConfidence: 0.88,
        damageScore: 6,
        severityScore: 6.2,
        severityLevel: SeverityLevel.medium,
        assignedDepartment: "Sanitation Dept",
        status: ComplaintStatus.assigned,
        slaDeadline:
            DateTime.now().add(const Duration(hours: 24)),
      ),
      ComplaintModel(
        id: "3",
        description: "Streetlight failure on highway",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "electricity",
        aiConfidence: 0.90,
        damageScore: 9,
        severityScore: 9.1,
        severityLevel: SeverityLevel.critical,
        assignedDepartment: "Electricity Dept",
        status: ComplaintStatus.assigned,
        slaDeadline:
            DateTime.now().subtract(const Duration(hours: 3)),
      ),
    ];
  }

  /*
  |--------------------------------------------------------------------------
  | UPDATE COMPLAINT STATUS (Officer Action)
  |--------------------------------------------------------------------------
  */

  void updateComplaintStatus(
      String complaintId, ComplaintStatus newStatus) {
    final updatedList = state.complaints.map((complaint) {
      if (complaint.id == complaintId) {
        return complaint.copyWith(status: newStatus);
      }
      return complaint;
    }).toList();

    state = state.copyWith(complaints: updatedList);
  }
}

/// Riverpod Provider
final officerProvider =
    StateNotifierProvider<OfficerNotifier, OfficerState>(
  (ref) => OfficerNotifier(),
);