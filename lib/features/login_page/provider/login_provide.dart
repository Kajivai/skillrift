import 'package:flutter/material.dart';
import 'package:skillrift/cores/response/api_response.dart';
import 'package:skillrift/cores/utils/local_storage.dart';
import 'package:skillrift/cores/utils/status_util.dart';
import 'package:skillrift/features/login_page/model/login_model.dart';
import 'package:skillrift/features/login_page/service/login_service.dart';
import 'package:skillrift/features/login_page/service/login_service_impl.dart';

class LoginProvider extends ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String? email, password, successMsg = "", errorMsg = "";
  bool isvisible = false;
  void visibility() {
    if (isvisible) {
      isvisible = false;
    } else {
      isvisible = true;
    }
    notifyListeners();
  }

  StatusUtil status = StatusUtil.none;
  void setStatus(StatusUtil updatedStatus) {
    status = updatedStatus;
    notifyListeners();
  }

  LoginService loginService = LoginServiceImpl();
  Future<void> login() async {
    setStatus(StatusUtil.loading);
    LoginModel data = LoginModel(
      // role: await LocalStorage.getString(LocalStorage.role),
      role: "FREELANCER",
      user: User(email: email, password: password),
    );
    ApiResponse<LoginModel> response = await loginService.login(data);
    if (response.success) {
      String token = response.data!.token!;
      await LocalStorage.saveString(LocalStorage.token, token);

      successMsg = response.message;
      setStatus(StatusUtil.success);
    } else {
      errorMsg = response.message;
      setStatus(StatusUtil.error);
    }
    notifyListeners();
  }
}
