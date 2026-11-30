import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_radius.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../shared/custom_icon_button.dart';

class CustomHeaderAppBarOfHomePageView extends StatelessWidget {
  const CustomHeaderAppBarOfHomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.appLocalizationProvider.defultAppLaguage == 'en'
          ? .rtl
          : .ltr,
      child: Row(
        mainAxisAlignment: .spaceBetween,
        spacing: 2,
        children: [
          Container(
            height: context.width * 0.1,
            width: context.height * 0.05,
            color: context.colorScheme.primary,
            child: Center(
              child: Text(
                context.appLocalizations!.lang_code,
                style: Theme.of(context).textTheme.headlineMedium!
                    .copyWith(color: context.colorScheme.scrim),
              ),
            ),
          ).circularRadius(12),
          CustomIconButton(
            onPress: () {
              final nextMode = context.appThemeProvider.themeMode.isLight
                  ? ThemeMode.dark
                  : ThemeMode.light;
              context.appThemeProvider.changeThemeMode(nextMode);
            },
            icon: context.appThemeProvider.themeMode.isLight
                ? ImageIcon(
                    AssetImage(Assets.assetsImagesModeSun),
                    color: context.colorScheme.primary,
                  )
                : ImageIcon(
                    AssetImage(Assets.assetsImagesModeMoon),
                    color: context.colorScheme.primary,
                  ),
          ),
          Expanded(child: SizedBox()),
          Column(
            crossAxisAlignment: .end,
            children: [
              Directionality(
                textDirection:
                    context.appLocalizationProvider.defultAppLaguage == 'en'
                    ? .ltr
                    : .rtl,
                child: Text(
                  '${context.appLocalizations!.welcome_back} ✨',
                  style: context.textTheme.displaySmall!.copyWith(
                    color: context.colorScheme.onSecondary,
                    fontWeight: .w300,
                  ),
                ),
              ),
              Text(
                FirebaseAuth.instance.currentUser?.displayName ?? 'm',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
