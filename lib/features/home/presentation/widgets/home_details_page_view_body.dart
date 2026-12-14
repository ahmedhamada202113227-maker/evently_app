import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/addEvent/data/models/event_model.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class HomeDetailsPageViewBody extends StatelessWidget {
  const HomeDetailsPageViewBody({super.key, required this.eventModel});

  final EventModel eventModel;

  @override
  Widget build(BuildContext context) {
    final lang = context.appLocalizationProvider.defultAppLaguage;
    final imageAsset = CategoryModel.resolveEventImage(
      categoryName: eventModel.eventCategoryName,
      fallbackImg: eventModel.eventImg,
      isDark: context.appThemeProvider.themeMode == ThemeMode.dark,
    );

    return ScrollConfiguration(
      behavior: context.scrollConfigurationBehavior.copyWith(scrollbars: false),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: Gap(35)),
            SliverToBoxAdapter(
              child: Container(
                width: context.width,
                height: context.height * 0.3,
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  image: DecorationImage(
                    image: AssetImage(imageAsset),
                    fit: .fill,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Directionality(
                textDirection: lang == 'en' ? .ltr : .rtl,
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    const Gap(15),
                    Row(
                      crossAxisAlignment: .start,
                      children: [
                        Expanded(
                          child: Text(
                            eventModel.eventTitle,
                            style: context.textTheme.displayLarge,
                          ),
                        ),
                      ],
                    ),
                    const Gap(15),
                    Container(
                      height: 85,
                      decoration: BoxDecoration(
                        color:
                            context.appThemeProvider.themeMode == ThemeMode.dark
                            ? context.colorScheme.surface
                            : context.colorScheme.scrim,
                        border: Border.all(
                          color: context.colorScheme.onPrimary,
                        ),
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
                                  DateFormat.yMMMMd(
                                    lang,
                                  ).format(eventModel.eventDate),
                                  style: context.textTheme.displayMedium,
                                ),
                                Text(
                                  DateFormat.jm(
                                    lang,
                                  ).format(eventModel.eventTime),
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
                    const Gap(16),
                    Row(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          context.appLocalizations!.description,
                          style: context.textTheme.displayMedium,
                        ),
                      ],
                    ),
                    const Gap(10),
                    Container(
                      decoration: BoxDecoration(
                        color:
                            context.appThemeProvider.themeMode == ThemeMode.dark
                            ? context.colorScheme.surface
                            : context.colorScheme.scrim,
                        border: Border.all(
                          color: context.colorScheme.onPrimary,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Text(
                          eventModel.eventDesc,
                          style: context.textTheme.displaySmall,
                        ),
                      ),
                    ),
                    const Gap(16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
