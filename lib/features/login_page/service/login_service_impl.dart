import 'package:skillrift/cores/network/dio_http.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/api_const.dart';
import 'package:skillrift/features/login_page/model/login_model.dart';
import 'package:skillrift/features/login_page/service/login_service.dart';

class LoginServiceImpl extends LoginService {
  @override
  Future<ApiResponse<LoginModel>> login(LoginModel data) async {
    final response = await DioHttp().post(
      url: "${Api.baseUrl}${Api.path}${Api.login}",
      data: data,
    );
    return ApiResponse<LoginModel>(
      message: response.message,
      success: response.success,
      type: response.type,
      data: response.data != null ? LoginModel.fromJson(response.data) : null,
    );
  }
}
