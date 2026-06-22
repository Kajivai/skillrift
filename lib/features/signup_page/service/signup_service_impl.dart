import 'dart:io';

import 'package:skillrift/cores/network/dio_http.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/api_const.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/features/signup_page/model/client_model.dart';
import 'package:skillrift/features/signup_page/model/cloud_model.dart';
import 'package:skillrift/features/signup_page/model/district_model.dart';
import 'package:skillrift/features/signup_page/model/freelancer_model.dart';
import 'package:skillrift/features/signup_page/model/province_model.dart';
import 'package:skillrift/features/signup_page/service/signup_service.dart';

class SignupServiceImpl extends SignupService {
  @override
  Future<ApiResponse<List<Provinces>>> getProvinces() async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.province}",
    );
    return ApiResponse<List<Provinces>>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null
          ? (response.data['provinces'] as List)
                .map((p) => Provinces.fromJson(p))
                .toList()
          : [],
    );
  }

  @override
  Future<ApiResponse<List<Districts>>> getDistricts(int id) async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.district}/$id",
    );
    return ApiResponse<List<Districts>>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null
          ? (response.data['districts'] as List)
                .map((p) => Districts.fromJson(p))
                .toList()
          : [],
    );
  }

  @override
  Future<ApiResponse<List<String>>> getWorkCategory() async {
    final response = await DioHttp().get(
      url: "${Api.baseUrl}${Api.path}${Api.workCategories}",
    );
    return ApiResponse<List<String>>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null
          ? (response.data as List<dynamic>).map((wc) => wc.toString()).toList()
          : [],
    );
  }

  @override
  Future<ApiResponse<CloudModel>> uploadFilesToCloud(
    File file,
    String folder,
  ) async {
    final response = await DioHttp().uploadToCloudinary(
      filePath: file.path,
      folder: "skillrift/$folder/",
    );
    return ApiResponse<CloudModel>(
      message: response.message,
      success: response.success,
      type: response.type,
      data: response.data != null ? CloudModel.fromJson(response.data!) : null,
    );
  }

  @override
  Future<ApiResponse<FreelancerModel>> registerFreelancer(
    FreelancerModel freelancerInfo,
  ) async {
    final response = await DioHttp().post(
      url: "${Api.baseUrl}${Api.path}${Api.registerFreelancer}",
      data: freelancerInfo.toJson(),
    );
    return ApiResponse<FreelancerModel>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null
          ? FreelancerModel.fromJson(response.data)
          : null,
    );
  }

  @override
  Future<ApiResponse<ClientModel>> registerClient(
    ClientModel clientInfo,
  ) async {
    final response = await DioHttp().post(
      url: "${Api.baseUrl}${Api.path}${Api.registerClient}",
      data: clientInfo.toJson(),
    );
    return ApiResponse<ClientModel>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null ? ClientModel.fromJson(response.data) : null,
    );
  }
}
