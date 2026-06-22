import 'package:skillrift/cores/response/api_response.dart';

abstract class SplashScreenService {
  Future<ApiResponse<String>> checkToken(String token);
}
