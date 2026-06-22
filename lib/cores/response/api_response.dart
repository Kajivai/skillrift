import 'package:skillrift/cores/utils/api_status_utils.dart';

class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final ApiStatus type;

  ApiResponse({
    required this.success,
    required this.message,
    required this.type,
    this.data,
  });
}
