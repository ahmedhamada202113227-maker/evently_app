import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../shared/custom_text_button.dart';
import '../../data/models/page_view_model.dart';
import 'one_page_view_item.dart';

class OnboardingPageViewBody extends StatefulWidget {
  const OnboardingPageViewBody({super.key});

  @override
  State<OnboardingPageViewBody> createState() => _OnboardingPageViewBodyState();
}

class _OnboardingPageViewBodyState extends State<OnboardingPageViewBody> {
  List<PageViewModel> get _list => getList(context);

  late final PageController _pageController;

  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Gap(10),
          Row(
            children: [
              Expanded(
                child: ImageIcon(
                  AssetImage(Assets.assetsImagesOnboardingEvently),
                  color: context.colorScheme.primary,
                ),
              ),
              Expanded(child: SizedBox()),
              TextButton(
                onPressed: () {
                  _pageController.animateToPage(
                    _list.length - 1,
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                },
                style: TextButton.styleFrom(
                  fixedSize: Size(80, 35),
                  backgroundColor: context.colorScheme.surface,
                  foregroundColor: Theme.of(context).colorScheme.primary,
                  textStyle: context.textTheme.headlineMedium
                ),

                child: Text(context.appLocalizations!.skip),
              ),
            ],
          ),
          Gap(15),
          Expanded(
            child: PageViewBuilder(
              pageController: _pageController,
              curruntPage: _currentPage,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              list: _list,
            ),
          ),
          CustomTextButton(
            txt: _currentPage == _list.length - 1
                ? context.appLocalizations!.get_started
                : context.appLocalizations!.next,
            onPressed: () {
              if (_currentPage < _list.length - 1) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              } else {
                Navigator.pushNamed(context, AppRoutes.root);
              }
            },
          ),
          Gap(10),
        ],
      ),
    );
  }
}

class PageViewBuilder extends StatelessWidget {
  const PageViewBuilder({
    super.key,
    required this._list,
    this.onPageChanged,
    required this._pageController,
    required this.curruntPage,
  });

  final List<PageViewModel> _list;
  final void Function(int)? onPageChanged;
  final PageController _pageController;
  final int curruntPage;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: onPageChanged,
      itemCount: 3,
      itemBuilder: (context, index) => OnePageViewItem(
        pageViewModel: _list[index],
        curruntPage: curruntPage.toDouble(),
      ),
    );
  }
}
