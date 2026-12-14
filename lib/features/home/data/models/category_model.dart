// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/presentation/widgets/one_card_item_of_vertical_events.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  String categoryId;
  String categoryNameAR;
  String categoryNameEN;
  String? categoryBGImgDark;
  String? categoryBGImgLight;
  String categoryIcon;
  CategoryModel({
    required this.categoryId,
    required this.categoryNameAR,
    required this.categoryNameEN,
    this.categoryBGImgDark,
    this.categoryBGImgLight,
    required this.categoryIcon,
  });

  static List<CategoryModel> getAllCategoriesList() {
    return [
      CategoryModel(
        categoryId: '0',
        categoryNameAR: 'الكل',
        categoryNameEN: 'All',
        categoryIcon: Assets.assetsImagesEventsCategoriesIconsAll,
      ),
      CategoryModel(
        categoryId: '0',
        categoryNameAR: 'الرياضة',
        categoryNameEN: 'Sports',

        categoryBGImgDark: Assets.assetsImagesBackGroundsSport,
        categoryBGImgLight: Assets.assetsImagesBackGroundsSport1,
        categoryIcon: Assets.assetsImagesEventsCategoriesIconsSport,
      ),
      CategoryModel(
        categoryId: '0',
        categoryNameAR: 'الكتب',
        categoryNameEN: 'Book Club',
        categoryBGImgDark: Assets.assetsImagesBackGroundsBookClub,
        categoryBGImgLight: Assets.assetsImagesBackGroundsBookClub1,
        categoryIcon: Assets.assetsImagesEventsCategoriesIconsBook,
      ),
      CategoryModel(
        categoryId: '0',
        categoryNameAR: 'عيد الميلاد',
        categoryNameEN: 'Birthday',
        categoryBGImgDark: Assets.assetsImagesBackGroundsBirthday,
        categoryBGImgLight: Assets.assetsImagesBackGroundsBirthday1,
        categoryIcon: Assets.assetsImagesAuthIconsLock,
      ),
    ];
  }

  // static List<Widget> buildTabPages(BuildContext context) {
  //   return [
  //     OneCardItemOfVerticalEvents(
  //       color: context.colorScheme.surface,
  //       colorBorderSide: context.colorScheme.onPrimary,
  //       imgLight: Assets.assetsImagesBackGroundsBirthday1,
  //       imgDark: Assets.assetsImagesBackGroundsBirthday,
  //       text: '21 Jan',
  //     ),
  //     OneCardItemOfVerticalEvents(
  //       color: context.colorScheme.surface,
  //       colorBorderSide: context.colorScheme.onPrimary,
  //       imgLight: Assets.assetsImagesBackGroundsBookClub1,
  //       imgDark: Assets.assetsImagesBackGroundsBirthday,
  //       text: '27 Jan',
  //     ),
  //     OneCardItemOfVerticalEvents(
  //       color: context.colorScheme.surface,
  //       colorBorderSide: context.colorScheme.onPrimary,
  //       imgLight: Assets.assetsImagesBackGroundsBookClub1,
  //       imgDark: Assets.assetsImagesBackGroundsBirthday,
  //       text: '27 Jan',
  //     ),
  //     OneCardItemOfVerticalEvents(
  //       color: context.colorScheme.surface,
  //       colorBorderSide: context.colorScheme.onPrimary,
  //       imgLight: Assets.assetsImagesBackGroundsBookClub1,
  //       imgDark: Assets.assetsImagesBackGroundsBirthday,
  //       text: '27 Jan',
  //     ),
  //   ];
  // }

  static List<CategoryModel> getCategoriesList() {
    return getAllCategoriesList().sublist(1);
  }

  static String resolveEventImage({
    required String categoryName,
    required String fallbackImg,
    required bool isDark,
  }) {
    final categories = getAllCategoriesList();
    final matchingCategory = categories.firstWhere(
      (cat) => cat.categoryNameEN.toLowerCase() == categoryName.toLowerCase(),
      orElse: () => categories.firstWhere(
        (cat) =>
            cat.categoryBGImgDark == fallbackImg ||
            cat.categoryBGImgLight == fallbackImg,
        orElse: () => categories[1],
      ),
    );

    if (isDark) {
      return matchingCategory.categoryBGImgDark ?? fallbackImg;
    }
    return matchingCategory.categoryBGImgLight ??
        matchingCategory.categoryBGImgDark ??
        fallbackImg;
  }
}
