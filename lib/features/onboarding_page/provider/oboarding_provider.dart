import 'package:flutter/material.dart';

class OnboardingProvider extends ChangeNotifier {
  int onboardCount = 0;
  bool isNewUser = false;
  void onBoardCount() {
    onboardCount++;
    notifyListeners();
  }

  void checkUser(bool value) {
    isNewUser = value;
    notifyListeners();
  }
}
