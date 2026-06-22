import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/features/home_page/model/Freelancer_model.dart';
import 'package:skillrift/features/home_page/model/client_model.dart';
import 'package:skillrift/features/home_page/service/home_service.dart';
import 'package:skillrift/features/home_page/service/home_service_impl.dart';

class HomeProvider extends ChangeNotifier {
  StatusUtil status = StatusUtil.none;
  void setStatus(StatusUtil updatedStatus) {
    status = updatedStatus;
    notifyListeners();
  }

  HomeService homeService = HomeServiceImpl();
  FreelancerModel freelancerInfo = FreelancerModel();
  ClientModel clientInfo = ClientModel();
  Future<void> getInfo() async {
    setStatus(StatusUtil.loading);
    String role = await LocalStorage.getString(LocalStorage.role);
    if (role == "FREELANCER") {
      ApiResponse<FreelancerModel> response = await homeService
          .getFreelancerInfo();
      if (response.success) {
        freelancerInfo.role = response.data!.role;
        freelancerInfo.user = response.data!.user;
        setStatus(StatusUtil.success);
      } else {
        setStatus(StatusUtil.error);
      }
    } else {
      ApiResponse<ClientModel> response = await homeService.getClientInfo();
      if (response.success) {
        clientInfo.role = response.data!.role;
        clientInfo.user = response.data!.user;
        setStatus(StatusUtil.success);
      } else {
        setStatus(StatusUtil.error);
      }
    }
    notifyListeners();
  }
}
