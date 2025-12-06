import 'package:responsi2mobilepaket1_h1d023057/helpers/user_info.dart';
class LogoutBloc {
  static Future logout() async {
    await UserInfo().logout();
  }
}