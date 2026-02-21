import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Civilian"),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () => context.pushNamed("mapView"),
          ),
        ],
      ),
      body: ResponsiveLayout(
        mobile: _buildContent(context),
        tablet: _buildContent(context),
        desktop: _buildContent(context),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.pushNamed("reportIssue"),
        backgroundColor: AppColors.primary,
        label: const Text("Report Issue"),
        icon: const Icon(Icons.add),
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
          _buildHeader(),
          const SizedBox(height: 32),
          _buildQuickCategories(context),
          const SizedBox(height: 32),
          _buildRecentComplaintsSection(context),
        ],
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | HEADER
  |--------------------------------------------------------------------------
  */

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Welcome to Civilian",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "AI-powered civic intelligence for better governance.",
          style: TextStyle(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | QUICK CATEGORIES
  |--------------------------------------------------------------------------
  */

  Widget _buildQuickCategories(BuildContext context) {
    final categories = [
      {"icon": Icons.construction, "label": "Road"},
      {"icon": Icons.lightbulb, "label": "Streetlight"},
      {"icon": Icons.water_damage, "label": "Drainage"},
      {"icon": Icons.opacity, "label": "Water Supply"},
      {"icon": Icons.delete, "label": "Garbage"},
    ];

    final columns = Breakpoints.gridColumns(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Report",
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            final item = categories[index];
            return _buildCategoryCard(
              context,
              icon: item["icon"] as IconData,
              label: item["label"] as String,
            );
          },
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required IconData icon,
    required String label,
  }) {
    return InkWell(
      onTap: () => context.pushNamed("reportIssue"),
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 32,
                color: AppColors.primary,
              ),
              const SizedBox(height: 12),
              Text(
                label,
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

  /*
  |--------------------------------------------------------------------------
  | RECENT COMPLAINTS
  |--------------------------------------------------------------------------
  */

  Widget _buildRecentComplaintsSection(BuildContext context) {
    // Placeholder mock data
    final recentComplaints = [
      {
        "title": "Pothole near School Road",
        "status": "In Progress",
      },
      {
        "title": "Streetlight not working",
        "status": "Resolved",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Recent Complaints",
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        ...recentComplaints.map(
          (complaint) => Card(
            child: ListTile(
              title: Text(complaint["title"]!),
              subtitle: Text(complaint["status"]!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ),
        ),
      ],
    );
  }
}