import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeDetailsPageViewBody extends StatelessWidget {
  const HomeDetailsPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: context.scrollConfigurationBehavior.copyWith(scrollbars: false),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: Gap(35)),
            SliverToBoxAdapter(
              child: Container(
                width: context.width,
                height: context.height * 0.3,
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  image: DecorationImage(
                    image: AssetImage(Assets.assetsImagesBackGroundsBookClub1),
                    fit: .fill,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Gap(15),
                  Row(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'We’re going to play football',
                        style: context.textTheme.displayLarge,
                      ),
                    ],
                  ),
                  Gap(15),
                  Container(
                    height: 85,
                    decoration: BoxDecoration(
                      color:
                          context.appThemeProvider.themeMode == ThemeMode.dark
                          ? context.colorScheme.surface
                          : context.colorScheme.scrim,
                      border: Border.all(color: context.colorScheme.onPrimary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        spacing: 15,
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                              color: context.colorScheme.surface,
                              border: Border.all(
                                color: context.colorScheme.onPrimary,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ImageIcon(
                                AssetImage(
                                  Assets.assetsImagesSharedIconsCalendarAdd,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: .center,
                            crossAxisAlignment: .start,
                            spacing: 3,
                            children: [
                              Text(
                                '21 January ',
                                style: context.textTheme.displayMedium,
                              ),
                              Text(
                                '12:12 PM',
                                style: context.textTheme.displayMedium!
                                    .copyWith(
                                      color: context.colorScheme.onSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(16),
                  Directionality(
                    textDirection:
                        context.appLocalizationProvider.defultAppLaguage == 'en'
                        ? .ltr
                        : .rtl,
                    child: Row(
                      crossAxisAlignment: .start,
                      children: [
                        Directionality(
                          textDirection:
                              context
                                      .appLocalizationProvider
                                      .defultAppLaguage ==
                                  'en'
                              ? .ltr
                              : .rtl,
                          child: Text(
                            context.appLocalizations!.description,
                            style: context.textTheme.displayMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(10),
                  Container(
                    decoration: BoxDecoration(
                      color:
                          context.appThemeProvider.themeMode == ThemeMode.dark
                          ? context.colorScheme.surface
                          : context.colorScheme.scrim,
                      border: Border.all(color: context.colorScheme.onPrimary),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis  feugiat.',
                        style: context.textTheme.displaySmall,
                      ),
                    ),
                  ),
                  Gap(16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
