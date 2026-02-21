import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../shared/models/complaint_model.dart';

class ComplaintsTableScreen extends StatelessWidget {
  const ComplaintsTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complaint Management"),
      ),
      body: ResponsiveLayout(
        mobile: _buildMobileView(context),
        tablet: _buildDesktopView(context),
        desktop: _buildDesktopView(context),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | MOCK DATA (Replace with Provider Later)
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
        damageScore: 8,
        severityScore: 8.4,
        severityLevel: SeverityLevel.high,
        assignedDepartment: "Roads Dept",
        status: ComplaintStatus.inProgress,
        slaDeadline: DateTime.now().add(const Duration(hours: 10)),
      ),
      ComplaintModel(
        id: "2",
        description: "Streetlight not working",
        latitude: 0,
        longitude: 0,
        createdAt: DateTime.now(),
        category: "electricity",
        aiConfidence: 0.85,
        damageScore: 5,
        severityScore: 5.2,
        severityLevel: SeverityLevel.medium,
        assignedDepartment: "Electricity Dept",
        status: ComplaintStatus.assigned,
        slaDeadline: DateTime.now().subtract(const Duration(hours: 3)),
      ),
    ];
  }

  /*
  |--------------------------------------------------------------------------
  | MOBILE VIEW (CARD LIST)
  |--------------------------------------------------------------------------
  */

  Widget _buildMobileView(BuildContext context) {
    final complaints = _mockComplaints();
    final padding = Breakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 16),
      child: ListView.separated(
        itemCount: complaints.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final complaint = complaints[index];
          return _buildComplaintCard(complaint);
        },
      ),
    );
  }

  Widget _buildComplaintCard(ComplaintModel complaint) {
    final isOverdue = complaint.isOverdue;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              complaint.description,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text("Category: ${complaint.category}"),
            const SizedBox(height: 8),
            Row(
              children: [
                _buildSeverityBadge(complaint),
                const SizedBox(width: 12),
                _buildStatusBadge(complaint),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              isOverdue ? "SLA Overdue" : "Within SLA",
              style: TextStyle(
                color:
                    isOverdue ? AppColors.error : AppColors.success,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | DESKTOP VIEW (DATA TABLE)
  |--------------------------------------------------------------------------
  */

  Widget _buildDesktopView(BuildContext context) {
    final complaints = _mockComplaints();
    final padding = Breakpoints.horizontalPadding(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(
              AppColors.primary.withOpacity(0.1)),
          columns: const [
            DataColumn(label: Text("ID")),
            DataColumn(label: Text("Description")),
            DataColumn(label: Text("Category")),
            DataColumn(label: Text("Severity")),
            DataColumn(label: Text("Department")),
            DataColumn(label: Text("Status")),
            DataColumn(label: Text("SLA")),
          ],
          rows: complaints.map((complaint) {
            final isOverdue = complaint.isOverdue;

            return DataRow(
              cells: [
                DataCell(Text(complaint.id)),
                DataCell(Text(complaint.description)),
                DataCell(Text(complaint.category)),
                DataCell(_buildSeverityBadge(complaint)),
                DataCell(Text(complaint.assignedDepartment)),
                DataCell(_buildStatusBadge(complaint)),
                DataCell(
                  Text(
                    isOverdue ? "Overdue" : "Active",
                    style: TextStyle(
                      color: isOverdue
                          ? AppColors.error
                          : AppColors.success,
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | BADGES
  |--------------------------------------------------------------------------
  */

  Widget _buildSeverityBadge(ComplaintModel complaint) {
    final color = _severityColor(complaint.severityLevel.name);

    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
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

  Widget _buildStatusBadge(ComplaintModel complaint) {
    final isResolved =
        complaint.status == ComplaintStatus.resolved;

    final color =
        isResolved ? AppColors.success : AppColors.warning;

    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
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
}