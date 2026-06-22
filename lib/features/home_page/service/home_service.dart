import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/features/home_page/model/Freelancer_model.dart';
import 'package:skillrift/features/home_page/model/client_model.dart';

abstract class HomeService {
  Future<ApiResponse<ClientModel>> getClientInfo();

  Future<ApiResponse<FreelancerModel>> getFreelancerInfo();
}
