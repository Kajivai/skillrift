import 'dart:io';

import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/features/signup_page/model/client_model.dart';
import 'package:skillrift/features/signup_page/model/cloud_model.dart';
import 'package:skillrift/features/signup_page/model/district_model.dart';
import 'package:skillrift/features/signup_page/model/freelancer_model.dart';
import 'package:skillrift/features/signup_page/model/province_model.dart';

abstract class SignupService {
  Future<ApiResponse<List<Provinces>>> getProvinces();

  Future<ApiResponse<List<Districts>>> getDistricts(int id);

  Future<ApiResponse<List<String>>> getWorkCategory();

  Future<ApiResponse<CloudModel>> uploadFilesToCloud(File file, String folder);

  Future<ApiResponse<FreelancerModel>> registerFreelancer(
    FreelancerModel freelancerInfo,
  );

  Future<ApiResponse<ClientModel>> registerClient(ClientModel clientInfo);
}
