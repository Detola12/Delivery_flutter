import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:new_app/pages/authentication/login.dart';
import 'package:new_app/pages/onboarding/intro.dart';
import 'package:new_app/theme/get_images.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Delivery',
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      initialRoute: '/',

      getPages: [
        GetPage(
          name: '/',
          page: () => const TAppBar(),
        ),
        GetPage(
          name: '/login',
          page: () => const Login(),
        ),
      ],
    );
  }
}

class TAppBar extends StatelessWidget {
  const TAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          title:
          SvgPicture.asset(
            GetImages.belle,
            height: 50.0,
            colorFilter: ColorFilter.mode(
              Colors.black,
              BlendMode.srcIn,
            ),
          ),
          centerTitle: true,
        ),
        body: Intro()
    );
  }
}

