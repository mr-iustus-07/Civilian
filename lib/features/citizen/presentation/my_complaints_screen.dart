import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../shared/models/complaint_model.dart';

class MyComplaintsScreen extends StatelessWidget {
  const MyComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Complaints"),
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

    // Temporary mock data (replace with provider later)
    final complaints = _mockComplaints();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Track Your Reported Issues",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: complaints.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    itemCount: complaints.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final complaint = complaints[index];
                      return _buildComplaintCard(context, complaint);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | COMPLAINT CARD
  |--------------------------------------------------------------------------
  */

  Widget _buildComplaintCard(
      BuildContext context, ComplaintModel complaint) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopRow(complaint),
            const SizedBox(height: 12),
            Text(
              complaint.description,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Category: ${complaint.category}",
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            _buildSlaInfo(complaint),
          ],
        ),
      ),
    );
  }

  Widget _buildTopRow(ComplaintModel complaint) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSeverityBadge(complaint),
        _buildStatusBadge(complaint),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SEVERITY BADGE
  |--------------------------------------------------------------------------
  */

  Widget _buildSeverityBadge(ComplaintModel complaint) {
    final color = _severityColor(complaint.severityLevel.name);

    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        complaint.severityLevel.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | STATUS BADGE
  |--------------------------------------------------------------------------
  */

  Widget _buildStatusBadge(ComplaintModel complaint) {
    final isResolved =
        complaint.status == ComplaintStatus.resolved;

    final color =
        isResolved ? AppColors.success : AppColors.warning;

    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        complaint.status.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SLA INFO
  |--------------------------------------------------------------------------
  */

  Widget _buildSlaInfo(ComplaintModel complaint) {
    if (complaint.slaDeadline == null) {
      return const SizedBox.shrink();
    }

    final isOverdue = complaint.isOverdue;

    return Row(
      children: [
        Icon(
          isOverdue ? Icons.warning : Icons.schedule,
          size: 18,
          color:
              isOverdue ? AppColors.error : AppColors.textSecondary,
        ),
        const SizedBox(width: 6),
        Text(
          isOverdue
              ? "SLA Overdue"
              : "Due by ${complaint.slaDeadline}",
          style: TextStyle(
            color:
                isOverdue ? AppColors.error : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | EMPTY STATE
  |--------------------------------------------------------------------------
  */

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        "No complaints submitted yet.",
        style: TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | HELPERS
  |--------------------------------------------------------------------------
  */

  Color _severityColor(String level) {
    switch (level) {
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

  /*
  |--------------------------------------------------------------------------
  | MOCK DATA (Replace with Provider later)
  |--------------------------------------------------------------------------
  */

  List<ComplaintModel> _mockComplaints() {
    return [
      ComplaintModel(
        id: "1",
        description: "Large pothole near school road",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "road",
        aiConfidence: 0.92,
        damageScore: 8.0,
        severityScore: 8.5,
        severityLevel: SeverityLevel.high,
        assignedDepartment: "Roads Department",
        status: ComplaintStatus.inProgress,
        slaDeadline: DateTime.now().add(const Duration(hours: 12)),
      ),
      ComplaintModel(
        id: "2",
        description: "Streetlight not working",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "electricity",
        aiConfidence: 0.88,
        damageScore: 5.0,
        severityScore: 5.5,
        severityLevel: SeverityLevel.medium,
        assignedDepartment: "Electricity Department",
        status: ComplaintStatus.resolved,
        slaDeadline: DateTime.now().subtract(const Duration(hours: 2)),
        resolvedAt: DateTime.now(),
      ),
    ];
  }
}