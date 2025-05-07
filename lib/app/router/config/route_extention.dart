import 'package:urolog/app/router/config/navigation_service.dart';
import 'package:urolog/utils/di.dart';

/// Global instance of NavigationService
final nav = locator<NavigationService>();

extension NavHelpers on NavigationService {
  void toHome() => go('/');
  void toLogin() => push('/login');
  void toForgotPassEmail() => pushNamed('forgotPassEmail');
  void toForgotPassEmailOtp() => pushNamed('forgotPassEmailOtp');


  void goBack() => pop();
}
