

import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:new_app/pages/authentication/login.dart';
import 'package:new_app/pages/onboarding/intro.dart';

class AppRoutes {
  static const String intro = '/intro';
  static const String login = '/login';
  static const String home = '/home';

  static List<GetPage> routes = [
    GetPage(name: intro, page: () => Intro()),
    GetPage(name: login, page: () => Login()),
    // GetPage(name: home, page: () => HomePage()),
  ];
}