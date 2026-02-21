class AppStrings {
  AppStrings._();

  /*
  |--------------------------------------------------------------------------
  | BRANDING
  |--------------------------------------------------------------------------
  */

  static const String appName = "Civilian";
  static const String appTagline =
      "AI-Driven Civic Intelligence Platform";
  static const String appShortDescription =
      "Smarter governance through intelligent infrastructure monitoring.";

  /*
  |--------------------------------------------------------------------------
  | AUTH
  |--------------------------------------------------------------------------
  */

  static const String loginTitle = "Sign In";
  static const String loginSubtitle =
      "Access your civic intelligence dashboard";
  static const String emailLabel = "Email";
  static const String passwordLabel = "Password";
  static const String loginButton = "Login";
  static const String logoutButton = "Logout";

  static const String invalidEmailMessage =
      "Please enter a valid email address";
  static const String requiredFieldMessage =
      "This field is required";
  static const String minPasswordLengthMessage =
      "Minimum 6 characters required";

  /*
  |--------------------------------------------------------------------------
  | SPLASH
  |--------------------------------------------------------------------------
  */

  static const String splashLoadingMessage =
      "Initializing Civic Intelligence...";

  /*
  |--------------------------------------------------------------------------
  | CITIZEN MODULE
  |--------------------------------------------------------------------------
  */

  static const String welcomeMessage =
      "Welcome to Civilian";
  static const String reportIssueTitle =
      "Submit Civic Complaint";
  static const String analyzeButton =
      "Analyze & Submit";
  static const String myComplaintsTitle =
      "My Complaints";
  static const String mapViewTitle =
      "Civic Risk Map";

  static const String uploadImageLabel =
      "Upload Infrastructure Image";
  static const String descriptionLabel =
      "Issue Description";
  static const String locationLabel =
      "Detected Location";

  static const String analyzingMessage =
      "Analyzing infrastructure severity...";

  /*
  |--------------------------------------------------------------------------
  | OFFICER MODULE
  |--------------------------------------------------------------------------
  */

  static const String officerDashboardTitle =
      "Officer Dashboard";
  static const String analyticsTitle =
      "Governance Analytics";
  static const String complaintsManagementTitle =
      "Complaint Management";
  static const String heatmapTitle =
      "AI Risk Heatmap";

  static const String totalComplaints =
      "Total Complaints";
  static const String highSeverity =
      "High Severity";
  static const String slaCompliance =
      "SLA Compliance";
  static const String averageResolution =
      "Average Resolution Time";

  /*
  |--------------------------------------------------------------------------
  | SEVERITY LABELS
  |--------------------------------------------------------------------------
  */

  static const String severityLow = "LOW";
  static const String severityMedium = "MEDIUM";
  static const String severityHigh = "HIGH";
  static const String severityCritical = "CRITICAL";

  /*
  |--------------------------------------------------------------------------
  | STATUS LABELS
  |--------------------------------------------------------------------------
  */

  static const String statusAssigned = "ASSIGNED";
  static const String statusInProgress = "IN PROGRESS";
  static const String statusResolved = "RESOLVED";
  static const String statusOverdue = "OVERDUE";

  /*
  |--------------------------------------------------------------------------
  | SLA
  |--------------------------------------------------------------------------
  */

  static const String slaOverdueMessage =
      "SLA Overdue – Immediate Action Required";
  static const String slaActiveMessage =
      "Within SLA Timeline";

  /*
  |--------------------------------------------------------------------------
  | AI & INTELLIGENCE
  |--------------------------------------------------------------------------
  */

  static const String aiAnalysisResult =
      "AI Analysis Result";
  static const String civicSeverityIndex =
      "Civic Severity Index";
  static const String autoRoutingDecision =
      "Auto Routing Decision";
  static const String riskClusterDetected =
      "High-risk cluster detected";

  /*
  |--------------------------------------------------------------------------
  | ERROR MESSAGES
  |--------------------------------------------------------------------------
  */

  static const String networkError =
      "Network error. Please check your connection.";
  static const String serverError =
      "Server error occurred. Please try again later.";
  static const String unknownError =
      "Unexpected error occurred.";

  /*
  |--------------------------------------------------------------------------
  | EMPTY STATES
  |--------------------------------------------------------------------------
  */

  static const String noComplaintsYet =
      "No complaints submitted yet.";
  static const String noDataAvailable =
      "No data available.";

  /*
  |--------------------------------------------------------------------------
  | BUTTONS
  |--------------------------------------------------------------------------
  */

  static const String retry = "Retry";
  static const String cancel = "Cancel";
  static const String confirm = "Confirm";
}