import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/complaint_model.dart';

/// Complaint State
///
/// Holds:
/// - Complaint list
/// - Currently analyzing complaint
/// - Loading state
/// - Error state
class ComplaintState {
  final List<ComplaintModel> complaints;
  final ComplaintModel? currentComplaint;
  final bool isLoading;
  final String? errorMessage;

  const ComplaintState({
    this.complaints = const [],
    this.currentComplaint,
    this.isLoading = false,
    this.errorMessage,
  });

  ComplaintState copyWith({
    List<ComplaintModel>? complaints,
    ComplaintModel? currentComplaint,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ComplaintState(
      complaints: complaints ?? this.complaints,
      currentComplaint: currentComplaint ?? this.currentComplaint,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

/// Complaint Notifier
///
/// Responsibilities:
/// - Submit complaint
/// - Analyze complaint (AI call)
/// - Fetch complaints
/// - Update complaint status
class ComplaintNotifier extends StateNotifier<ComplaintState> {
  ComplaintNotifier() : super(const ComplaintState());

  /*
  |--------------------------------------------------------------------------
  | SUBMIT & ANALYZE COMPLAINT
  |--------------------------------------------------------------------------
  */

  Future<void> submitComplaint({
    required String description,
    required double latitude,
    required double longitude,
  }) async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      // Simulate API call (Replace with real API later)
      await Future.delayed(const Duration(seconds: 2));

      final complaint = ComplaintModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        description: description,
        latitude: latitude,
        longitude: longitude,
        createdAt: DateTime.now(),
        category: "road",
        aiConfidence: 0.93,
        damageScore: 8.2,
        severityScore: 8.7,
        severityLevel: SeverityLevel.high,
        assignedDepartment: "Roads Department",
        status: ComplaintStatus.assigned,
        slaDeadline:
            DateTime.now().add(const Duration(hours: 24)),
      );

      state = state.copyWith(
        complaints: [...state.complaints, complaint],
        currentComplaint: complaint,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /*
  |--------------------------------------------------------------------------
  | FETCH ALL COMPLAINTS
  |--------------------------------------------------------------------------
  */

  Future<void> fetchComplaints() async {
    try {
      state = state.copyWith(isLoading: true);

      // Replace with real API later
      await Future.delayed(const Duration(seconds: 1));

      state = state.copyWith(
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  /*
  |--------------------------------------------------------------------------
  | UPDATE STATUS (Officer Action Simulation)
  |--------------------------------------------------------------------------
  */

  void updateComplaintStatus(
      String complaintId, ComplaintStatus newStatus) {
    final updatedList = state.complaints.map((complaint) {
      if (complaint.id == complaintId) {
        return complaint.copyWith(status: newStatus);
      }
      return complaint;
    }).toList();

    state = state.copyWith(complaints: updatedList);
  }

  /*
  |--------------------------------------------------------------------------
  | CLEAR CURRENT COMPLAINT
  |--------------------------------------------------------------------------
  */

  void clearCurrentComplaint() {
    state = state.copyWith(currentComplaint: null);
  }
}

/// Riverpod Provider
final complaintProvider =
    StateNotifierProvider<ComplaintNotifier, ComplaintState>(
  (ref) => ComplaintNotifier(),
);