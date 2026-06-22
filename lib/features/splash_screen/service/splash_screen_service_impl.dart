import 'package:skillrift/cores/network/dio_http.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/api_const.dart';
import 'package:skillrift/features/splash_screen/model/validate_user_model.dart';
import 'package:skillrift/features/splash_screen/service/splash_screen_service.dart';

class SplashScreenServiceImpl extends SplashScreenService {
  @override
  Future<ApiResponse<String>> checkToken(String token) async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.validate}",
      token: token,
    );
    return ApiResponse<String>(
      message: response.message,
      success: response.success,
      type: response.type,
    );
  }
}
