import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:new_app/pages/authentication/login.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  void updatePageIndicator(index){
    currentPageIndex.value = index;
  }

  void dotNavigationClick(index){
    currentPageIndex.value = index;
    print(currentPageIndex.value);
    pageController.animateToPage(index, duration: Duration(milliseconds: 200), curve: Curves.easeIn);
  }

  void nextPage(){
    if(currentPageIndex.value == 1){
      Get.offAllNamed('/login');
    }
    else{
      int page = currentPageIndex.value + 1;
      print(page);
      pageController.nextPage(duration: Duration(milliseconds: 200), curve: Curves.easeInOut);
    }
  }

  void skipPage(){
    currentPageIndex.value = 2;
    pageController.jumpToPage(2);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

}