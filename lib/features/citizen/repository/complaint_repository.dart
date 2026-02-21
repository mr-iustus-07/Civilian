import 'package:dio/dio.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../shared/models/complaint_model.dart';

/// Abstract Repository Contract
///
/// Defines what operations are allowed.
/// This enables:
/// - Mock implementation
/// - Unit testing
/// - Clean architecture separation
abstract class IComplaintRepository {
  Future<ComplaintModel> submitComplaint({
    required String description,
    required double latitude,
    required double longitude,
  });

  Future<List<ComplaintModel>> fetchComplaints();

  Future<void> updateStatus({
    required String complaintId,
    required String status,
  });
}

/// Concrete Repository Implementation
///
/// Responsible for:
/// - Calling backend
/// - Parsing JSON
/// - Handling errors
/// - Returning domain models
class ComplaintRepository implements IComplaintRepository {
  final Dio _dio;

  ComplaintRepository(this._dio);

  /*
  |--------------------------------------------------------------------------
  | SUBMIT COMPLAINT
  |--------------------------------------------------------------------------
  */

  @override
  Future<ComplaintModel> submitComplaint({
    required String description,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.createComplaint,
        data: {
          "description": description,
          "latitude": latitude,
          "longitude": longitude,
        },
      );

      return ComplaintModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | FETCH ALL COMPLAINTS
  |--------------------------------------------------------------------------
  */

  @override
  Future<List<ComplaintModel>> fetchComplaints() async {
    try {
      final response =
          await _dio.get(ApiEndpoints.getAllComplaints);

      final List data = response.data;

      return data
          .map((json) => ComplaintModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | UPDATE STATUS
  |--------------------------------------------------------------------------
  */

  @override
  Future<void> updateStatus({
    required String complaintId,
    required String status,
  }) async {
    try {
      await _dio.patch(
        ApiEndpoints.complaintById(complaintId),
        data: {
          "status": status,
        },
      );
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  /*
  |--------------------------------------------------------------------------
  | ERROR HANDLING
  |--------------------------------------------------------------------------
  */

  String _handleDioError(DioException e) {
    if (e.response != null) {
      return e.response?.data["message"] ??
          "Server error occurred";
    } else {
      return "Network error. Please check connection.";
    }
  }
}