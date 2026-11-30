import 'package:dots_indicator/dots_indicator.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../data/models/page_view_model.dart';

class OnePageViewItem extends StatelessWidget {
  const OnePageViewItem({
    super.key,
    required this._pageViewModel,
    required this.curruntPage,
  });

  final PageViewModel _pageViewModel;
  final double curruntPage;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: context.scrollConfigurationBehavior.copyWith(scrollbars: false),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            FittedBox(
              child: ImageIcon(
                AssetImage(_pageViewModel.img),
                color: context.colorScheme.primary,
              ),
            ),
            DotsIndicator(
              dotsCount: 3,
              position: curruntPage,
              decorator: DotsDecorator(
                size: const Size.square(9.0),
                activeSize: const Size(24.0, 9.0),
                spacing: const EdgeInsets.symmetric(horizontal: 4.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
                color: context.colorScheme.onError,
                activeColor: context.colorScheme.primary,
              ),
            ),
            Gap(15),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                _pageViewModel.title,
                style: context.textTheme.titleSmall,
              ),
            ),
            Gap(15),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                _pageViewModel.subTitle,
                style: context.textTheme.headlineSmall!.copyWith(
                  color: context.colorScheme.onSecondary,
                  fontWeight: .w300
                ),
              ),
            ),
            Gap(15),
          ],
        ),
      ),
    );
  }
}
