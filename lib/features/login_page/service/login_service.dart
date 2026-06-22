import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/features/login_page/model/login_model.dart';

abstract class LoginService {
  Future<ApiResponse<LoginModel>> login(LoginModel data);
}
