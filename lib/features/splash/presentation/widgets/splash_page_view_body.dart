import 'package:animate_do/animate_do.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';

class SplashPageViewBody extends StatelessWidget {
  const SplashPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: ZoomIn(
              duration: Duration(seconds: 1),
              child: Image.asset(
                Assets.assetsImagesOnboardingEvently,
                width: 200,
                height: 200,
              ),
            ),
          ),
        ),
        ShakeY(
          delay: Duration(seconds: 1),
          onFinish: (direction) {
            Navigator.pushNamed(context, AppRoutes.letsStart);
          },
          child: Image.asset(
            Assets.assetsImagesOnboardingLogo,
            width: 150,
            height: 150,
          ),
        ),
      ],
    );
  }
}
