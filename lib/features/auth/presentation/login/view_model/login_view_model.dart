
import 'package:flutter/material.dart';
import 'package:urolog/features/auth/data/repositories/login_rx.dart';
import 'package:urolog/features/auth/model/login_response_model.dart';
// Add this import if not present
import 'package:rxdart/subjects.dart';

class LoginViewModel extends ChangeNotifier {
  bool isLogin = false;

  bool isObscure = false;
  bool isRememberMe = false;

  void toggleObscure() {
    isObscure = !isObscure;
    notifyListeners();
  }

  void toggleRememberMe() {
    isRememberMe = !isRememberMe;
    notifyListeners();
  }

  Future<bool> signIn({
    required String studentID,
    required String password,
    required BuildContext context,
  }) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // Instantiate LoginRx with required parameters
      final loginRx = LoginRx(
        empty: LoginResponseModel(),
        dataFetcher: BehaviorSubject<LoginResponseModel>(),
      );

      // Perform login
      LoginResponseModel data = await loginRx.login(
        studentID: studentID,
        password: password,
      );

      // Hide loading dialog
      Navigator.of(context, rootNavigator: true).pop();

      return data.status == 200;
    } catch (error) {
      // Hide loading dialog if error
      Navigator.of(context, rootNavigator: true).pop();
      return false;
    }
  }

  void checklogin(bool value) {
    isLogin = value;
    notifyListeners();
  }
}
