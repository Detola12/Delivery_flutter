import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../theme/get_images.dart';

class OnboardingPage extends StatelessWidget {
  final String subtitle;
  final String title;
  final String image;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  GetImages.blob2,
                  width: 300,
                  colorFilter: ColorFilter.mode(
                    Colors.teal.withOpacity(0.05),
                    BlendMode.srcIn,
                  ),
                ),
                SvgPicture.asset(image,
                  width: 400,
                  height: 400,
                ),
              ]
          ),
          SizedBox(height: 20),
          Text(title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20,),
          Text(subtitle,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w200,
                fontStyle: FontStyle.italic
            ),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
