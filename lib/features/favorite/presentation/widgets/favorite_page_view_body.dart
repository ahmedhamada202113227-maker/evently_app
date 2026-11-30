import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/features/home/presentation/widgets/one_card_item_of_vertical_events.dart';
import 'package:evently_app/shared/custom_text_field.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class FavoritePageViewBody extends StatelessWidget {
  const FavoritePageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: CustomTextField(
            hintTxt: context.appLocalizations!.search_for_event,
            suFFixIcon: Icon(
              Icons.search,
              color: context.colorScheme.primary,
              size: 32,
            ),
            hintStyle: context.textTheme.displaySmall!.copyWith(
              color: context.colorScheme.onError,
              fontSize: 12,
            ),
            contentPadding: EdgeInsets.only(left: 12),
          ).verticalPadding(16),
        ),

        // SliverList.separated(
        //   itemBuilder: (context, index) {
        //     return OneCardItemOfVerticalEvents(
        //       color: context.colorScheme.surface,
        //       colorBorderSide: context.colorScheme.onPrimary,
        //       imgLight: Assets.assetsImagesBackGroundsBirthday1,
        //       imgDark: Assets.assetsImagesBackGroundsBirthday,
        //       text: '21 Jan',
        //     );
        //   },
        //   separatorBuilder: (context, index) {
        //     return Gap(10);
        //   },
        // ),
      ],
    ).horizontalPadding(12).verticalPadding(8);
  }
}
