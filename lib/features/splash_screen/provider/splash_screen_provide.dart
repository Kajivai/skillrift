import 'package:flutter/material.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/features/splash_screen/service/splash_screen_service.dart';
import 'package:skillrift/features/splash_screen/service/splash_screen_service_impl.dart';

class SplashScreenProvider extends ChangeNotifier {
  bool? valid;

  StatusUtil status = StatusUtil.none;
  void setStatus(StatusUtil newStatus) {
    status = newStatus;
    notifyListeners();
  }

  SplashScreenService splashScreenService = SplashScreenServiceImpl();
  Future<void> checkToken() async {
    setStatus(StatusUtil.loading);
    String token = await LocalStorage.getString(LocalStorage.token);
    ApiResponse<String> response = await splashScreenService.checkToken(token);
    if (response.success) {
      valid = response.success;
      setStatus(StatusUtil.success);
    } else {
      valid = response.success;
      setStatus(StatusUtil.error);
    }
    notifyListeners();
  }
}
