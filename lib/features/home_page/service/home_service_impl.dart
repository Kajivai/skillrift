import 'package:skillrift/cores/network/dio_http.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/api_const.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/features/home_page/model/Freelancer_model.dart';
import 'package:skillrift/features/home_page/model/client_model.dart';
import 'package:skillrift/features/home_page/service/home_service.dart';

class HomeServiceImpl extends HomeService {
  @override
  Future<ApiResponse<ClientModel>> getClientInfo() async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.getUser}",
      token: await LocalStorage.getString(LocalStorage.token),
    );
    return ApiResponse<ClientModel>(
      message: response.message,
      success: response.success,
      type: response.type,
      data: response.data != null ? ClientModel.fromJson(response.data) : null,
    );
  }

  @override
  Future<ApiResponse<FreelancerModel>> getFreelancerInfo() async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.getUser}",
      token: await LocalStorage.getString(LocalStorage.token),
    );
    return ApiResponse<FreelancerModel>(
      message: response.message,
      success: response.success,
      type: response.type,
      data: response.data != null
          ? FreelancerModel.fromJson(response.data)
          : null,
    );
  }
}
