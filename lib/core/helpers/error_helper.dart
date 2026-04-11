import 'package:dio/dio.dart';

class ErrorHelper {
  static String extractErrorMessage(dynamic error) {
    if (error is DioException) {
      final response = error.response;
      final data = response?.data;
      return _extractFromData(data);
    }
    return error.toString();
  }

  static String _extractFromData(dynamic data) {
    if (data is Map<String, dynamic>) {
      // Prioritize validation errors
      if (data['errors'] is Map<String, dynamic>) {
        final errorsMap = data['errors'] as Map<String, dynamic>;
        final allErrors = errorsMap.values
            .expand((v) => v is List ? v : [v])
            .map((e) => e.toString())
            .toList();
        if (allErrors.isNotEmpty) return allErrors.join('\n');
      }
      
      // Secondary check for message field
      if (data['message'] != null) {
        return data['message'].toString();
      }
      
      // Support for different key names if applicable
      if (data['error'] != null) {
        return data['error'].toString();
      }
    }
    
    if (data is String) return data;
    
    return 'An unexpected error occurred. Please try again.';
  }
}
