import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Officer Dashboard"),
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
    final columns = Breakpoints.gridColumns(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Civic Governance Overview",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 24),

            // KPI GRID
            GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                _KpiCard(
                  title: "Total Complaints",
                  value: "124",
                  color: AppColors.primary,
                  icon: Icons.report,
                ),
                _KpiCard(
                  title: "High Severity",
                  value: "38",
                  color: AppColors.severityHigh,
                  icon: Icons.warning,
                ),
                _KpiCard(
                  title: "SLA Compliance",
                  value: "82%",
                  color: AppColors.success,
                  icon: Icons.check_circle,
                ),
                _KpiCard(
                  title: "Avg Resolution",
                  value: "18 hrs",
                  color: AppColors.accent,
                  icon: Icons.timer,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ALERT SECTION
            _buildHighRiskAlert(),

            const SizedBox(height: 32),

            // QUICK ACTIONS
            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _ActionCard(
                  title: "Manage Complaints",
                  icon: Icons.table_chart,
                  onTap: () =>
                      context.pushNamed("officerComplaints"),
                ),
                _ActionCard(
                  title: "Analytics",
                  icon: Icons.bar_chart,
                  onTap: () =>
                      context.pushNamed("officerAnalytics"),
                ),
                _ActionCard(
                  title: "Risk Heatmap",
                  icon: Icons.map,
                  onTap: () =>
                      context.pushNamed("officerHeatmap"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighRiskAlert() {
    return Card(
      color: AppColors.severityHigh.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: const [
            Icon(
              Icons.warning_amber_rounded,
              color: AppColors.severityHigh,
              size: 28,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "High-risk cluster detected near School Road. Immediate attention recommended.",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
|--------------------------------------------------------------------------
| KPI CARD
|--------------------------------------------------------------------------
*/

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
|--------------------------------------------------------------------------
| ACTION CARD
|--------------------------------------------------------------------------
*/

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: AppColors.primary),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}