import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Governance Analytics"),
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
              "Civic Intelligence Overview",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 24),

            _buildSeverityDistribution(),
            const SizedBox(height: 32),

            _buildCategoryBarChart(),
            const SizedBox(height: 32),

            _buildResolutionTrend(),
            const SizedBox(height: 32),

            _buildDepartmentPerformance(),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SEVERITY PIE CHART
  |--------------------------------------------------------------------------
  */

  Widget _buildSeverityDistribution() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Severity Distribution",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                      value: 20,
                      color: AppColors.severityLow,
                      title: "Low",
                    ),
                    PieChartSectionData(
                      value: 30,
                      color: AppColors.severityMedium,
                      title: "Medium",
                    ),
                    PieChartSectionData(
                      value: 35,
                      color: AppColors.severityHigh,
                      title: "High",
                    ),
                    PieChartSectionData(
                      value: 15,
                      color: AppColors.severityCritical,
                      title: "Critical",
                    ),
                  ],
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | CATEGORY BAR CHART
  |--------------------------------------------------------------------------
  */

  Widget _buildCategoryBarChart() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Complaints by Category",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 250,
              child: BarChart(
                BarChartData(
                  barGroups: [
                    _barGroup(0, 25),
                    _barGroup(1, 18),
                    _barGroup(2, 14),
                    _barGroup(3, 10),
                    _barGroup(4, 8),
                  ],
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          const categories = [
                            "Road",
                            "Light",
                            "Drain",
                            "Water",
                            "Garbage"
                          ];
                          return Text(
                            categories[value.toInt()],
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _barGroup(int x, double value) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          color: AppColors.primary,
          width: 18,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | RESOLUTION TREND (LINE CHART)
  |--------------------------------------------------------------------------
  */

  Widget _buildResolutionTrend() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Resolution Trend (Weekly)",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(1, 5),
                        FlSpot(2, 8),
                        FlSpot(3, 6),
                        FlSpot(4, 12),
                        FlSpot(5, 9),
                      ],
                      isCurved: true,
                      color: AppColors.accent,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                  ],
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | DEPARTMENT PERFORMANCE TABLE
  |--------------------------------------------------------------------------
  */

  Widget _buildDepartmentPerformance() {
    final departments = [
      {"name": "Roads Dept", "score": 0.82},
      {"name": "Sanitation", "score": 0.74},
      {"name": "Electricity", "score": 0.91},
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Department Performance Ranking",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Column(
              children: departments.map((dept) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(dept["name"] as String),
                  trailing: Text(
                    (dept["score"] as double)
                        .toStringAsFixed(2),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
            )
          ],
        ),
      ),
    );
  }
}