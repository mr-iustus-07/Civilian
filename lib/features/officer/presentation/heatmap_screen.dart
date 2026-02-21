import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class HeatmapScreen extends StatefulWidget {
  const HeatmapScreen({super.key});

  @override
  State<HeatmapScreen> createState() => _HeatmapScreenState();
}

class _HeatmapScreenState extends State<HeatmapScreen> {
  GoogleMapController? _controller;

  final LatLng _initialPosition =
      const LatLng(8.0883, 77.5385); // Example base location

  final Set<Circle> _riskCircles = {};
  final Set<Marker> _riskMarkers = {};

  @override
  void initState() {
    super.initState();
    _loadMockHeatData();
  }

  /*
  |--------------------------------------------------------------------------
  | MOCK HEATMAP DATA (Replace with backend later)
  |--------------------------------------------------------------------------
  */

  void _loadMockHeatData() {
    _riskCircles.addAll([
      _buildRiskCircle(
        id: "zone1",
        position: const LatLng(8.0890, 77.5400),
        radius: 200,
        color: AppColors.severityHigh,
      ),
      _buildRiskCircle(
        id: "zone2",
        position: const LatLng(8.0865, 77.5360),
        radius: 150,
        color: AppColors.severityMedium,
      ),
      _buildRiskCircle(
        id: "zone3",
        position: const LatLng(8.0875, 77.5425),
        radius: 250,
        color: AppColors.severityCritical,
      ),
    ]);

    _riskMarkers.addAll([
      Marker(
        markerId: const MarkerId("cluster1"),
        position: const LatLng(8.0890, 77.5400),
        infoWindow:
            const InfoWindow(title: "High Risk Cluster (12 cases)"),
      ),
      Marker(
        markerId: const MarkerId("cluster2"),
        position: const LatLng(8.0865, 77.5360),
        infoWindow:
            const InfoWindow(title: "Medium Risk Cluster (7 cases)"),
      ),
    ]);
  }

  Circle _buildRiskCircle({
    required String id,
    required LatLng position,
    required double radius,
    required Color color,
  }) {
    return Circle(
      circleId: CircleId(id),
      center: position,
      radius: radius,
      fillColor: color.withOpacity(0.25),
      strokeColor: color,
      strokeWidth: 2,
    );
  }

  /*
  |--------------------------------------------------------------------------
  | UI
  |--------------------------------------------------------------------------
  */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Risk Heatmap"),
      ),
      body: ResponsiveLayout(
        mobile: _buildMap(context),
        tablet: _buildMap(context),
        desktop: _buildMap(context),
      ),
    );
  }

  Widget _buildMap(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: CameraPosition(
            target: _initialPosition,
            zoom: 14,
          ),
          circles: _riskCircles,
          markers: _riskMarkers,
          onMapCreated: (controller) {
            _controller = controller;
          },
          zoomControlsEnabled: true,
          myLocationEnabled: true,
        ),

        Positioned(
          right: Breakpoints.isMobile(context) ? 16 : 32,
          top: Breakpoints.isMobile(context) ? 16 : 32,
          child: _buildLegend(),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | LEGEND PANEL
  |--------------------------------------------------------------------------
  */

  Widget _buildLegend() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Risk Levels",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _legendRow("Medium Risk Zone", AppColors.severityMedium),
            _legendRow("High Risk Zone", AppColors.severityHigh),
            _legendRow("Critical Cluster", AppColors.severityCritical),
          ],
        ),
      ),
    );
  }

  Widget _legendRow(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: color.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2),
            ),
          ),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}