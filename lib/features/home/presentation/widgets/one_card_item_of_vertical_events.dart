import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../addEvent/data/models/event_model.dart';

class OneCardItemOfVerticalEvents extends StatelessWidget {
  const OneCardItemOfVerticalEvents({
    super.key,
    required this.eventModel,
  });

  final EventModel eventModel;

  @override
  Widget build(BuildContext context) {
    final imageAsset = CategoryModel.resolveEventImage(
      categoryName: eventModel.eventCategoryName,
      fallbackImg: eventModel.eventImg,
      isDark: context.appThemeProvider.themeMode == ThemeMode.dark,
    );

    return InkWell(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.homeDetails,
        arguments: eventModel,
      ),
      child: Container(
        height: 230,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imageAsset),
            fit: .fill,
          ),
          color: context.colorScheme.surface,
          border: Border.all(color: context.colorScheme.onPrimary),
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
                constraints: const BoxConstraints(minWidth: 90, maxWidth: 180),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  border: Border.all(color: context.colorScheme.onPrimary),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    eventModel.eventTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                      Expanded(
                        child: Text(
                          eventModel.eventDesc,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.displayMedium!.copyWith(
                            color: context.colorScheme.primary,
                            fontWeight: .w600,
                          ),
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
