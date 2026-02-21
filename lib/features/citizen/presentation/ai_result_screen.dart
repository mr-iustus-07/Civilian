import 'package:flutter/material.dart';
import '../../../shared/models/complaint_model.dart';
import '../../../shared/models/severity_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class AiResultScreen extends StatelessWidget {
  final ComplaintModel complaint;

  const AiResultScreen({
    super.key,
    required this.complaint,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Analysis Result"),
      ),
      body: ResponsiveLayout(
        mobile: _buildContent(context),
        tablet: _buildContent(context),
        desktop: _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final padding = Breakpoints.horizontalPadding(context);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImageSection(),
          const SizedBox(height: 24),
          _buildCategorySection(),
          const SizedBox(height: 24),
          _buildSeveritySection(),
          const SizedBox(height: 24),
          _buildRoutingSection(),
          const SizedBox(height: 24),
          _buildStatusSection(),
        ],
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | CATEGORY
  |--------------------------------------------------------------------------
  */

  Widget _buildCategorySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Category",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              complaint.category,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | IMAGE + DETECTION
  |--------------------------------------------------------------------------
  */

  Widget _buildImageSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Detected Issue",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            if (complaint.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  complaint.imageUrl!,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 12),
            Text(
              "Category: ${complaint.category.toUpperCase()}",
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              "AI Confidence: ${(complaint.aiConfidence * 100).toStringAsFixed(1)}%",
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SEVERITY
  |--------------------------------------------------------------------------
  */

  Widget _buildSeveritySection() {
    final severityColor = _getSeverityColor();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Civic Severity Index",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: severityColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    complaint.severityLevel.name.toUpperCase(),
                    style: TextStyle(
                      color: severityColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  complaint.severityScore.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildSeverityBreakdown(),
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityBreakdown() {
    return Column(
      children: [
        _buildBreakdownRow(
            "Damage Score", complaint.damageScore * 0.4),
        _buildBreakdownRow(
            "Traffic Weight", complaint.damageScore * 0.2),
        _buildBreakdownRow(
            "Sensitive Zone", complaint.damageScore * 0.2),
      ],
    );
  }

  Widget _buildBreakdownRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value.toStringAsFixed(2)),
        ],
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | ROUTING
  |--------------------------------------------------------------------------
  */

  Widget _buildRoutingSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Auto Routing Decision",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text("Assigned Department: ${complaint.assignedDepartment}"),
            if (complaint.slaDeadline != null)
              Text(
                "SLA Deadline: ${complaint.slaDeadline}",
                style: const TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | STATUS
  |--------------------------------------------------------------------------
  */

  Widget _buildStatusSection() {
    final isOverdue = complaint.isOverdue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              isOverdue ? Icons.warning : Icons.check_circle,
              color: isOverdue
                  ? AppColors.error
                  : AppColors.success,
            ),
            const SizedBox(width: 12),
            Text(
              isOverdue
                  ? "SLA Overdue"
                  : "Within SLA Timeline",
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | HELPERS
  |--------------------------------------------------------------------------
  */

  Color _getSeverityColor() {
    switch (complaint.severityLevel.name) {
      case "low":
        return AppColors.severityLow;
      case "medium":
        return AppColors.severityMedium;
      case "high":
        return AppColors.severityHigh;
      case "critical":
        return AppColors.severityCritical;
      default:
        return AppColors.primary;
    }
  }
}