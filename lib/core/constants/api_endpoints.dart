/// Centralized API Endpoint Configuration for Civilian
///
/// Rules:
/// - Never hardcode URLs inside services.
/// - Use environment-aware base URLs.
/// - Keep API versioning centralized.
/// - Group endpoints by feature.
/// - Easy to scale when backend grows.

class ApiEndpoints {
  ApiEndpoints._();

  /*
  |--------------------------------------------------------------------------
  | ENVIRONMENT CONFIGURATION
  |--------------------------------------------------------------------------
  */

  /// Change this when switching environments
  static const bool isProduction = false;

  static const String _devBaseUrl = "http://localhost:8000/api";
  static const String _prodBaseUrl = "https://api.civilian.in/api";

  static String get baseUrl => isProduction ? _prodBaseUrl : _devBaseUrl;

  /// API versioning (future-proofing)
  static const String apiVersion = "v1";

  static String get versionedBase => "$baseUrl/$apiVersion";

  /*
  |--------------------------------------------------------------------------
  | AUTH ENDPOINTS
  |--------------------------------------------------------------------------
  */

  static String get login => "$versionedBase/auth/login";
  static String get register => "$versionedBase/auth/register";

  /*
  |--------------------------------------------------------------------------
  | COMPLAINT ENDPOINTS
  |--------------------------------------------------------------------------
  */

  static String get createComplaint => "$versionedBase/complaints";
  static String get analyzeComplaint => "$versionedBase/complaints/analyze";
  static String get getAllComplaints => "$versionedBase/complaints";
  static String complaintById(String id) =>
      "$versionedBase/complaints/$id";

  /*
  |--------------------------------------------------------------------------
  | OFFICER / DASHBOARD ENDPOINTS
  |--------------------------------------------------------------------------
  */

  static String get dashboardStats => "$versionedBase/dashboard/stats";
  static String get departmentPerformance =>
      "$versionedBase/dashboard/department-performance";
  static String get riskHeatmap => "$versionedBase/dashboard/risk-heatmap";

  /*
  |--------------------------------------------------------------------------
  | FILE / IMAGE ENDPOINTS
  |--------------------------------------------------------------------------
  */

  static String get uploadImage => "$versionedBase/upload";
}