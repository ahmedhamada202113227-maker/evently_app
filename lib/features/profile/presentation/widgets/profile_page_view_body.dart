import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfilePageViewBody extends StatelessWidget {
  const ProfilePageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              Container(
                height: context.height * 0.2,
                width: context.width * 0.40,
                decoration: BoxDecoration(
                  shape: .circle,
                  image: DecorationImage(
                    image: AssetImage(
                      Assets.assetsImagesOnboardingRouteSplashLogo,
                    ),
                  ),
                ),
              ),
              Text(
                FirebaseAuth.instance.currentUser?.displayName ?? 'm',
                style: context.textTheme.titleSmall,
              ),
              Text(
                FirebaseAuth.instance.currentUser?.email ?? '@gmail.com',
                style: context.textTheme.displaySmall!.copyWith(
                  color: context.colorScheme.onSecondary,
                ),
              ),
              Gap(45),
              CustomProfileWidget(
                headerTxt: context.appLocalizations!.dark_mode,
                widget: Switch(
                  value: context.appThemeProvider.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    context.appThemeProvider.changeThemeMode(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                  activeThumbColor: context.colorScheme.scrim,
                  activeTrackColor: context.colorScheme.primary,
                  inactiveTrackColor: context.colorScheme.onPrimary,
                  inactiveThumbColor: context.colorScheme.primary,
                ),
              ),
              Gap(15),
              CustomProfileWidget(
                headerTxt: context.appLocalizations!.language,
                widget: Padding(
                  padding:
                      context.appLocalizationProvider.defultAppLaguage == 'en'
                      ? EdgeInsets.only(right: context.width * 0.03)
                      : EdgeInsets.only(left: context.width * 0.03),
                  child:
                      context.appLocalizationProvider.defultAppLaguage == 'en'
                      ? PopupMenuButton(
                          color: context.colorScheme.primary,
                          popUpAnimationStyle: .new(
                            curve: FlippedCurve(Curves.easeInExpo),
                          ),

                          tooltip: 'Select lang',
                          useRootNavigator: true,
                          surfaceTintColor: Colors.orange,
                          shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          position: .over,
                          itemBuilder: (context) => [
                            PopupMenuItem<String>(
                              onTap: () {
                                context.appLocalizationProvider
                                    .changeAppLanguage('ar');
                              },
                              value: context.appLocalizations!.lang_code_en,
                              child: Text(
                                context.appLocalizations!.lang_code_en,
                              ),
                            ),
                          ],
                          child: ImageIcon(
                            AssetImage(
                              Assets.assetsImagesSharedIconsArrowRight,
                            ),
                          ),
                        )
                      : PopupMenuButton(
                          color: context.colorScheme.primary,
                          popUpAnimationStyle: .new(
                            curve: FlippedCurve(Curves.easeInExpo),
                          ),

                          tooltip: 'Select lang',
                          useRootNavigator: true,
                          surfaceTintColor: Colors.orange,
                          shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          position: .over,

                          itemBuilder: (context) => [
                            PopupMenuItem<String>(
                              onTap: () {
                                context.appLocalizationProvider
                                    .changeAppLanguage('en');
                              },
                              value: context.appLocalizations!.lang_code_en,
                              child: Text(
                                context.appLocalizations!.lang_code_en,
                              ),
                            ),
                          ],
                          child: Transform.flip(
                            flipX: true,
                            child: ImageIcon(
                              AssetImage(
                                Assets.assetsImagesSharedIconsArrowRight,
                              ),
                            ),
                          ),
                        ),
                ),
              ),
              Gap(15),
              CustomProfileWidget(
                headerTxt: context.appLocalizations!.logout,
                widget: Padding(
                  padding:
                      context.appLocalizationProvider.defultAppLaguage == 'en'
                      ? EdgeInsets.only(right: context.width * 0.03)
                      : EdgeInsets.only(left: context.width * 0.03),
                  child:
                      context.appLocalizationProvider.defultAppLaguage == 'en'
                      ? ImageIcon(
                          AssetImage(Assets.assetsImagesSharedIconsLogout),
                          color: context.colorScheme.error,
                        )
                      : Transform.flip(
                          flipX: true,
                          child: ImageIcon(
                            AssetImage(Assets.assetsImagesSharedIconsLogout),
                            color: context.colorScheme.error,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ],
    ).horizontalPadding(12).verticalPadding(8);
  }
}

class CustomProfileWidget extends StatelessWidget {
  const CustomProfileWidget({
    super.key,
    required this.headerTxt,
    required this.widget,
  });
  final String headerTxt;
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.07,
      width: context.width,
      decoration: BoxDecoration(
        color: context.appThemeProvider.themeMode == ThemeMode.dark
            ? context.colorScheme.surface
            : context.colorScheme.scrim,
        border: Border.all(color: context.colorScheme.onPrimary),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              headerTxt,
              style: context.textTheme.displayMedium!.copyWith(
                color: context.appThemeProvider.themeMode == ThemeMode.dark
                    ? context.colorScheme.scrim
                    : context.colorScheme.shadow,
                fontWeight: .w400,
              ),
            ),
            widget,
          ],
        ),
      ),
    );
  }
}
