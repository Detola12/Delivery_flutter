import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:new_app/pages/onboarding/onboarding.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../controllers/OnboardingController.dart';
import '../../theme/get_images.dart';

class Intro extends StatefulWidget {
  const Intro({super.key});

  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> {
  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: controller.updatePageIndicator,
                  children: [
                    OnboardingPage(
                      title: 'Welcome to the fastest delivery app',
                      subtitle: 'Get your deliveries asap',
                      image: GetImages.orderRide,
                    ),
                    OnboardingPage(
                      title: 'We use nitro on bicycles for delivery!',
                      subtitle: 'Get your deliveries asap',
                      image: GetImages.deliveryBro,
                    ),
                  ],
                ),
              ),
              OnboardingNavigation(),
              Positioned(
                  right: 0,
                  left: 0,
                  bottom: 40,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Obx(() => controller.currentPageIndex.value == 0
                        ? Row(
                      children: [
                        OnboardingSkip(),
                        SizedBox(width: 10),
                        OnboardingNext(),
                      ],
                    ) : SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          OnboardingController.instance.nextPage();
                        },
                        style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 50)
                        ),
                        child: const Text(
                          'Proceed to Login',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white
                          ),
                        ),
                      ),
                    )
                    ),
                  )
              )
            ],
          ),
        ),
      ],
    );
  }
}

class OnboardingNext extends StatelessWidget {
  const OnboardingNext({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: OutlinedButton(
        onPressed: (){
          OnboardingController.instance.nextPage();
          // print(OnboardingController().currentPageIndex.value);
        },
        style: OutlinedButton.styleFrom(
            backgroundColor: Colors.teal,
            side: BorderSide.none,

            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)
            ),
            padding: EdgeInsets.symmetric(vertical: 14,horizontal: 50)
        ),
        child: const Text('Next',
          style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white
          ),
        ),
      ),
    );
  }
}

class OnboardingSkip extends StatelessWidget {
  const OnboardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: OutlinedButton(
        onPressed: (){
          OnboardingController.instance.skipPage();

        },
        style: OutlinedButton.styleFrom(
            backgroundColor: Colors.teal[100],
            side: BorderSide.none,
            textStyle: TextStyle(
                fontWeight: FontWeight.w600
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)
            ),
            padding: EdgeInsets.symmetric(vertical: 15.5,horizontal: 50)
        ),
        child: const Text('Skip'),
      ),
    );
  }
}

class OnboardingNavigation extends StatelessWidget {
  const OnboardingNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    return Positioned(
        bottom: 200,  // Add this
        left: 0,
        right: 0,
        child: Center(  // Add Center widget
          child: SmoothPageIndicator(
            controller: controller.pageController,
            count: 2,
            effect: const JumpingDotEffect(
                activeDotColor: Colors.teal,
                dotHeight: 14,
                dotWidth: 14
            ),
            onDotClicked: controller.dotNavigationClick,
          ),
        )
    );
  }
}
