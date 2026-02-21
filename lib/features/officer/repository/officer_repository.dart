import 'package:dio/dio.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../shared/models/complaint_model.dart';

/// Dashboard Aggregate Model
///
/// Separate from ComplaintModel because
/// dashboard metrics are aggregated backend responses.
class OfficerDashboardData {
  final int totalComplaints;
  final int highSeverityCount;
  final double slaComplianceRate;
  final double averageResolutionHours;

  final Map<String, int> categoryDistribution;
  final Map<String, double> departmentPerformance;

  const OfficerDashboardData({
    required this.totalComplaints,
    required this.highSeverityCount,
    required this.slaComplianceRate,
    required this.averageResolutionHours,
    required this.categoryDistribution,
    required this.departmentPerformance,
  });

  factory OfficerDashboardData.fromJson(Map<String, dynamic> json) {
    return OfficerDashboardData(
      totalComplaints: json['total_complaints'] ?? 0,
      highSeverityCount: json['high_severity'] ?? 0,
      slaComplianceRate:
          (json['sla_compliance'] ?? 0).toDouble(),
      averageResolutionHours:
          (json['avg_resolution_hours'] ?? 0).toDouble(),
      categoryDistribution:
          Map<String, int>.from(json['category_distribution'] ?? {}),
      departmentPerformance:
          Map<String, double>.from(json['department_performance'] ?? {}),
    );
  }
}

/// Heatmap Cluster Model
class HeatmapCluster {
  final double latitude;
  final double longitude;
  final int complaintCount;
  final String severity;

  const HeatmapCluster({
    required this.latitude,
    required this.longitude,
    required this.complaintCount,
    required this.severity,
  });

  factory HeatmapCluster.fromJson(Map<String, dynamic> json) {
    return HeatmapCluster(
      latitude: (json['latitude']).toDouble(),
      longitude: (json['longitude']).toDouble(),
      complaintCount: json['complaint_count'],
      severity: json['severity'],
    );
  }
}

/// Repository Contract
abstract class IOfficerRepository {
  Future<List<ComplaintModel>> fetchComplaints();

  Future<OfficerDashboardData> fetchDashboardMetrics();

  Future<List<HeatmapCluster>> fetchHeatmapClusters();

  Future<void> updateComplaintStatus({
    required String complaintId,
    required String status,
  });
}

/// Concrete Implementation
class OfficerRepository implements IOfficerRepository {
  final Dio _dio;

  OfficerRepository(this._dio);

  /*
  |--------------------------------------------------------------------------
  | FETCH ALL COMPLAINTS
  |--------------------------------------------------------------------------
  */

  @override
  Future<List<ComplaintModel>> fetchComplaints() async {
    try {
      final response =
          await _dio.get(ApiEndpoints.getAllComplaints);

      final List data = response.data;

      return data
          .map((json) => ComplaintModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | FETCH DASHBOARD METRICS
  |--------------------------------------------------------------------------
  */

  @override
  Future<OfficerDashboardData> fetchDashboardMetrics() async {
    try {
      final response =
          await _dio.get(ApiEndpoints.dashboardStats);

      return OfficerDashboardData.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | FETCH HEATMAP CLUSTERS
  |--------------------------------------------------------------------------
  */

  @override
  Future<List<HeatmapCluster>> fetchHeatmapClusters() async {
    try {
      final response =
          await _dio.get(ApiEndpoints.riskHeatmap);

      final List data = response.data;

      return data
          .map((json) => HeatmapCluster.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | UPDATE COMPLAINT STATUS
  |--------------------------------------------------------------------------
  */

  @override
  Future<void> updateComplaintStatus({
    required String complaintId,
    required String status,
  }) async {
    try {
      await _dio.patch(
        ApiEndpoints.complaintById(complaintId),
        data: {"status": status},
      );
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | ERROR HANDLING
  |--------------------------------------------------------------------------
  */

  String _handleError(DioException e) {
    if (e.response != null) {
      return e.response?.data["message"] ??
          "Server error occurred";
    } else {
      return "Network error. Please check connection.";
    }
  }
}