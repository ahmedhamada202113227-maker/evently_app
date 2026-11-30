import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/extensions/app_radius.dart';
import 'package:evently_app/features/favorite/presentation/pages/favorite_page_view.dart';
import 'package:evently_app/features/home/presentation/pages/home_page_view.dart';
import 'package:evently_app/features/profile/presentation/pages/profile_page_view.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  int curruntPage = 0;
  void selectPage(int index) {
    curruntPage = index;
    setState(() {});
  }

  List<Widget> pages = [HomePageView(), FavoritePageView(), ProfilePageView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation:
          context.appLocalizationProvider.defultAppLaguage == 'en'
          ? .endDocked
          : .startDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addEvent),
        child: ImageIcon(
          AssetImage(Assets.assetsImagesSharedIconsAdd),
          color: context.colorScheme.scrim,
        ),
      ).onlyBottomPadding(context.height * 0.1 + 18),
      bottomNavigationBar: Directionality(
        textDirection: .ltr,
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            currentIndex: curruntPage,
            onTap: selectPage,
            backgroundColor: context.appThemeProvider.themeMode.isDark
                ? context.colorScheme.surface
                : context.colorScheme.scrim,
            items: [
              BottomNavigationBarItem(
                icon: curruntPage == 0
                    ? ActiveIcon(
                        imgIcon: Assets.assetsImagesBottonNavBarIconsHomeFilled,
                      )
                    : UnActiveIcon(
                        imgIcon:
                            Assets.assetsImagesBottonNavBarIconsHomeOutlined,
                      ),
                label: context.appLocalizations!.nav_home,
              ),
              BottomNavigationBarItem(
                icon: curruntPage == 1
                    ? ActiveIcon(
                        imgIcon:
                            Assets.assetsImagesBottonNavBarIconsHeartFilled,
                      )
                    : UnActiveIcon(
                        imgIcon:
                            Assets.assetsImagesBottonNavBarIconsHeartOutlined,
                      ),
                label: context.appLocalizations!.nav_favorite,
              ),
              BottomNavigationBarItem(
                icon: curruntPage == 2
                    ? ActiveIcon(
                        imgIcon:
                            Assets.assetsImagesBottonNavBarIconsProfileFilled,
                      )
                    : UnActiveIcon(
                        imgIcon:
                            Assets.assetsImagesBottonNavBarIconsProfileOutlined,
                      ),
                label: context.appLocalizations!.nav_profile,
              ),
            ],
          ),
        ).circularRadius(32),
      ),
      body: pages[curruntPage],
    );
  }
}

class UnActiveIcon extends StatelessWidget {
  const UnActiveIcon({super.key, required this.imgIcon});

  final String imgIcon;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(imgIcon, color: Color(0xff686868));
  }
}

class ActiveIcon extends StatelessWidget {
  const ActiveIcon({super.key, required this.imgIcon});

  final String imgIcon;
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(imgIcon, color: context.colorScheme.primary);
  }
}
