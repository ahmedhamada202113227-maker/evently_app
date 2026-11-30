import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OneCardItemOfVerticalEvents extends StatelessWidget {
  const OneCardItemOfVerticalEvents({
    super.key,
    required this.color,
    required this.colorBorderSide,
    required this.text,
    required this.imgLight,
    required this.imgDark,
  });

  final Color color;
  final Color colorBorderSide;
  final String text;
  final String imgLight;
  final String imgDark;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, AppRoutes.homeDetails),
      child: Container(
        height: 230,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: context.appThemeProvider.themeMode == ThemeMode.dark
                ? AssetImage(imgDark)
                : AssetImage(imgLight),
            fit: .fill,
          ),
          color: color,
          border: Border.all(color: colorBorderSide),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              top: context.height * 0.01,
              left: context.appLocalizationProvider.defultAppLaguage == 'en'
                  ? context.width * 0.02
                  : null,
              right: context.appLocalizationProvider.defultAppLaguage == 'ar'
                  ? context.width * 0.02
                  : null,
              child: Container(
                height: 50,
                width: 90,
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  border: Border.all(color: context.colorScheme.onPrimary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    text,
                    style: context.textTheme.headlineLarge!.copyWith(
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: context.height * 0.01,
              left: context.width * 0.02,
              right: context.width * 0.02,
              child: Container(
                height: 50,
                width: 90,
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  border: Border.all(color: context.colorScheme.onPrimary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        text,
                        style: context.textTheme.displayMedium!.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: .w600
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: SvgPicture.asset(
                          Assets.assetsImagesBottonNavBarIconsHeartFilled,
                        ),
                        color: context.colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
