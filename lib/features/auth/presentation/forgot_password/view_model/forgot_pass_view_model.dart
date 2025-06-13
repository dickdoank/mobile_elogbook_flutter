import 'package:flutter/material.dart';

class ForgotPassViewModel extends ChangeNotifier {
  bool isObscure = false;
  bool isObscure2 = false;

  void toggleObscure() {
    isObscure = !isObscure;
    notifyListeners();
  }

  void toggleObscure2() {
    isObscure2 = !isObscure2;
    notifyListeners();
  }
}
