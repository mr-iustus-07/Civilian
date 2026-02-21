import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../core/layout/breakpoints.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  GoogleMapController? _mapController;

  final LatLng _initialPosition =
      const LatLng(8.0883, 77.5385); // Example: Kanyakumari

  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _loadMockMarkers();
  }

  void _loadMockMarkers() {
    _markers = {
      _buildMarker(
        id: "1",
        position: const LatLng(8.0890, 77.5400),
        severity: "high",
      ),
      _buildMarker(
        id: "2",
        position: const LatLng(8.0870, 77.5350),
        severity: "medium",
      ),
      _buildMarker(
        id: "3",
        position: const LatLng(8.0860, 77.5420),
        severity: "critical",
      ),
    };
  }

  Marker _buildMarker({
    required String id,
    required LatLng position,
    required String severity,
  }) {
    return Marker(
      markerId: MarkerId(id),
      position: position,
      icon: BitmapDescriptor.defaultMarkerWithHue(
        _severityHue(severity),
      ),
      infoWindow: InfoWindow(
        title: "Issue Severity: ${severity.toUpperCase()}",
      ),
    );
  }

  double _severityHue(String severity) {
    switch (severity) {
      case "low":
        return BitmapDescriptor.hueGreen;
      case "medium":
        return BitmapDescriptor.hueOrange;
      case "high":
        return BitmapDescriptor.hueRed;
      case "critical":
        return BitmapDescriptor.hueViolet;
      default:
        return BitmapDescriptor.hueBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Civic Risk Map"),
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
          markers: _markers,
          onMapCreated: (controller) {
            _mapController = controller;
          },
          myLocationEnabled: true,
          zoomControlsEnabled: true,
        ),

        // Floating Risk Legend
        Positioned(
          right: Breakpoints.isMobile(context) ? 16 : 32,
          top: Breakpoints.isMobile(context) ? 16 : 32,
          child: _buildLegend(),
        ),
      ],
    );
  }

  Widget _buildLegend() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Severity Legend",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _legendRow("Low", AppColors.severityLow),
            _legendRow("Medium", AppColors.severityMedium),
            _legendRow("High", AppColors.severityHigh),
            _legendRow("Critical", AppColors.severityCritical),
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
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(label),
        ],
      ),
    );
  }
}