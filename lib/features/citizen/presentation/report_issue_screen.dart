import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/layout/responsive_layout.dart';
import '../../../shared/models/complaint_model.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final TextEditingController _descriptionController =
      TextEditingController();

  File? _selectedImage;
  bool _isAnalyzing = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image =
        await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  Future<void> _submitComplaint() async {
    if (_selectedImage == null ||
        _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please add image and description"),
        ),
      );
      return;
    }

    setState(() => _isAnalyzing = true);

    // Simulate AI processing delay
    await Future.delayed(const Duration(seconds: 2));

    // Temporary mock result (replace with API response later)
    final complaint = ComplaintModel(
      id: "temp-id",
      description: _descriptionController.text,
      imageUrl: null,
      latitude: 8.0883,
      longitude: 77.5385,
      createdAt: DateTime.now(),
      category: "road",
      aiConfidence: 0.91,
      damageScore: 7.8,
      severityScore: 8.2,
      severityLevel: SeverityLevel.high,
      assignedDepartment: "Roads Department",
      status: ComplaintStatus.assigned,
      slaDeadline:
          DateTime.now().add(const Duration(hours: 24)),
    );

    if (!mounted) return;

    setState(() => _isAnalyzing = false);

    context.pushNamed(
      "aiResult",
      extra: complaint,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Report Issue"),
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
          const Text(
            "Submit Civic Complaint",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),

          _buildImagePicker(),
          const SizedBox(height: 24),

          _buildDescriptionField(),
          const SizedBox(height: 24),

          _buildLocationPreview(),
          const SizedBox(height: 32),

          _buildSubmitButton(),
        ],
      ),
    );
  }

  /*
  |--------------------------------------------------------------------------
  | IMAGE PICKER
  |--------------------------------------------------------------------------
  */

  Widget _buildImagePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Upload Image",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: _pickImage,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: _selectedImage == null
                ? const Center(
                    child: Icon(
                      Icons.camera_alt,
                      size: 40,
                      color: AppColors.textSecondary,
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      _selectedImage!,
                      fit: BoxFit.cover,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | DESCRIPTION
  |--------------------------------------------------------------------------
  */

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Description",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descriptionController,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText:
                "Describe the issue (e.g., Large pothole near school entrance)",
          ),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | LOCATION PREVIEW (Mock)
  |--------------------------------------------------------------------------
  */

  Widget _buildLocationPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "Location",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Text(
          "Auto-detected location (Demo Mode)",
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  /*
  |--------------------------------------------------------------------------
  | SUBMIT BUTTON
  |--------------------------------------------------------------------------
  */

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isAnalyzing ? null : _submitComplaint,
        child: _isAnalyzing
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Text("Analyze & Submit"),
      ),
    );
  }
}