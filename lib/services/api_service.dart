import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/api_response_model.dart';

class ApiService {
  static const Duration _timeout = Duration(
    seconds: AppConstants.connectionTimeout,
  );

  // GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final uri = Uri.parse(endpoint);
      final response = await http.get(uri).timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST request
  static Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    try {
      final uri = Uri.parse(endpoint);
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: json.encode(data),
          )
          .timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // Handle HTTP response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final Map<String, dynamic> data = json.decode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return data;
      } else {
        throw ApiException(
          message: data['message'] ?? AppConstants.serverErrorMessage,
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(
        message: AppConstants.serverErrorMessage,
        statusCode: response.statusCode,
      );
    }
  }

  // Handle errors
  static ApiException _handleError(dynamic error) {
    if (error is ApiException) return error;

    return ApiException(
      message: AppConstants.networkErrorMessage,
      statusCode: 0,
    );
  }

  // Specific method for fetching contextual cards
  static Future<List<ApiResponseModel>> fetchContextualCards() async {
    try {
      final response = await get(AppConstants.apiEndpoint);

      // The API returns a list of response objects
      if (response is List) {
        return (response as List<dynamic>)
            .map((e) => ApiResponseModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        // If single object, wrap in list
        return [ApiResponseModel.fromJson(response)];
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw _handleError(e);
    }
  }
}

// Custom exception class for API errors
class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException({required this.message, required this.statusCode});

  @override
  String toString() => 'ApiException: $message (Status Code: $statusCode)';
}
