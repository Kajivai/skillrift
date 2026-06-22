import 'package:flutter/widgets.dart';
import 'package:skillrift/cores/utils/local_storage.dart';

class UserTypeProvider extends ChangeNotifier {
  Future<void> saveRole(String role) async {
    await LocalStorage.saveString(LocalStorage.role, role);
    notifyListeners();
  }
}
