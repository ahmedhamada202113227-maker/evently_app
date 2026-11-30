import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../shared/custom_text_button.dart';
import 'active_theme.dart';
import 'activelocalization.dart';
import 'row_component.dart';
import 'un_active_theme.dart';
import 'un_activelocalization.dart';

class LetsStartPageViewBody extends StatefulWidget {
  const LetsStartPageViewBody({super.key});

  @override
  State<LetsStartPageViewBody> createState() => _LetsStartPageViewBodyState();
}

class _LetsStartPageViewBodyState extends State<LetsStartPageViewBody> {
  bool isSelectedLang = true;
  bool isSelectedTheme = true;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Gap(10),
          ImageIcon(
            AssetImage(Assets.assetsImagesOnboardingEvently),
            color: context.colorScheme.primary,
          ),
          Gap(15),
          Expanded(
            child: ImageIcon(
              AssetImage(Assets.assetsImagesOnboardingOnboarding1),
              color: context.colorScheme.primary,
            ),
          ),
          Gap(10),
          Text(
            context.appLocalizations!.personalize_experience_title,
            style: context.textTheme.titleSmall,
          ),
          Gap(15),
          Text(
            context.appLocalizations!.personalize_experience_subtitle,

            style: context.textTheme.displayMedium!.copyWith(
              color: context.colorScheme.onSecondary,
            ),
          ),
          Gap(15),
          RowComponentBlock(
            headTitle: context.appLocalizations!.language,
            widget1: isSelectedLang == true
                ? Activelocalization(text: context.appLocalizations!.english)
                : UnActivelocalization(
                    text: context.appLocalizations!.english,
                    onPressed: () {
                      isSelectedLang = !isSelectedLang;
                      context.appLocalizationProvider.changeAppLanguage('en');
                      setState(() {});
                    },
                  ),
            widget2: isSelectedLang == true
                ? UnActivelocalization(
                    text: context.appLocalizations!.arabic,
                    onPressed: () {
                      isSelectedLang = !isSelectedLang;
                      context.appLocalizationProvider.changeAppLanguage('ar');
                      setState(() {});
                    },
                  )
                : Activelocalization(text: context.appLocalizations!.arabic),
          ),
          Gap(15),
          RowComponentBlock(
            headTitle: context.appLocalizations!.theme,
            widget1: isSelectedTheme == true
                ? ActiveTheme(iconImage: Assets.assetsImagesModeSun)
                : UnActiveTheme(
                    iconImage: Assets.assetsImagesModeSun,
                    onPressed: () {
                      isSelectedTheme = !isSelectedTheme;
                      context.appThemeProvider.changeThemeMode(ThemeMode.light);
                      setState(() {});
                    },
                  ),
            widget2: isSelectedTheme == true
                ? UnActiveTheme(
                    iconImage: Assets.assetsImagesModeMoon,
                    onPressed: () {
                      isSelectedTheme = !isSelectedTheme;
                      context.appThemeProvider.changeThemeMode(ThemeMode.dark);
                      setState(() {});
                    },
                  )
                : ActiveTheme(iconImage: Assets.assetsImagesModeMoon),
          ),
          Gap(15),
          CustomTextButton(
            txt: context.appLocalizations!.lets_start,
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
            },
          ),
        ],
      ),
    );
  }
}
