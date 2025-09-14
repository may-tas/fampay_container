import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/api_response_model.dart';

class ApiService {
  static const Duration _timeout = Duration(
    seconds: AppConstants.connectionTimeout,
  );

  // GET request
  static Future<dynamic> get(String endpoint) async {
    try {
      final uri = Uri.parse(endpoint);
      log('Making API request to: $endpoint');
      final response = await http.get(uri).timeout(_timeout);

      return _handleResponse(response);
    } catch (e) {
      log('API Request Error: ${e.toString()}');
      throw _handleError(e);
    }
  }

  // Handle HTTP response
  static dynamic _handleResponse(http.Response response) {
    try {
      log('API Response Status: ${response.statusCode}');
      log('API Response Body: ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final dynamic data = json.decode(response.body);
        return data;
      } else {
        // Try to parse error message from response
        try {
          final errorData = json.decode(response.body);
          final message =
              errorData['message'] ?? AppConstants.serverErrorMessage;
          throw ApiException(message: message, statusCode: response.statusCode);
        } catch (parseError) {
          // If can't parse error response, use generic message
          throw ApiException(
            message: AppConstants.serverErrorMessage,
            statusCode: response.statusCode,
          );
        }
      }
    } catch (e) {
      if (e is ApiException) rethrow;

      log('JSON Parse Error: ${e.toString()}');
      throw ApiException(
        message: 'Failed to parse API response: ${e.toString()}',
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
      log('Fetching contextual cards from API...');
      final response = await get(AppConstants.apiEndpoint);

      log('API Response type: ${response.runtimeType}');

      // Handle different response formats
      if (response is List) {
        log("API returned list with ${response.length} items");
        return response
            .map((e) => ApiResponseModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else if (response is Map<String, dynamic>) {
        log("API returned single object, wrapping in list");
        return [ApiResponseModel.fromJson(response)];
      } else {
        log('Unexpected response format: ${response.runtimeType}');
        throw ApiException(
          message: 'Unexpected API response format',
          statusCode: 200,
        );
      }
    } catch (e) {
      log('Error in fetchContextualCards: ${e.toString()}');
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
