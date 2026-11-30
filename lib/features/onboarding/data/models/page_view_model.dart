import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/widgets.dart';

class PageViewModel {
  final String img;
  final String title;
  final String subTitle;

  PageViewModel({
    required this.img,
    required this.title,
    required this.subTitle,
  });
}

List<PageViewModel> _list(BuildContext context) => [
  PageViewModel(
    img: Assets.assetsImagesOnboardingOnboarding2,
    title: context.appLocalizations!.onboarding_discover_title,
    subTitle: context.appLocalizations!.onboarding_discover_body,
  ),
  PageViewModel(
    img: Assets.assetsImagesOnboardingOnboarding3,
    title: context.appLocalizations!.onboarding_planning_title,
    subTitle: context.appLocalizations!.onboarding_planning_body,
  ),
  PageViewModel(
    img: Assets.assetsImagesOnboardingOnboarding4,
    title: context.appLocalizations!.onboarding_connect_title,
    subTitle: context.appLocalizations!.onboarding_connect_body,
  ),
];

List<PageViewModel> getList(BuildContext context) {
  List<PageViewModel> pageViewList = [];
  for (PageViewModel model in _list(context)) {
    pageViewList.add(model);
  }
  return pageViewList;
}
