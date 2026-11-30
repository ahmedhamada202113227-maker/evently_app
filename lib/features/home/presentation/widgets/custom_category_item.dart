import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:flutter/material.dart';

class CustomCategoryItem extends StatelessWidget {
  const CustomCategoryItem({
    super.key,
    required this.categoryModel,
    required this.isSelected,
    required this.index,
  });

  final CategoryModel categoryModel;
  final int isSelected;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.all(12),
      constraints: BoxConstraints(minWidth: 100),
      height: 50,
      decoration: BoxDecoration(
        color: isSelected == index
            ? context.colorScheme.primary
            : context.appThemeProvider.themeMode == ThemeMode.dark
            ? context.colorScheme.surface
            : context.colorScheme.scrim,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected == index
              ? Colors.transparent
              : context.colorScheme.onPrimary,

          width: 1.5,
        ),
      ),

      child: Row(
        mainAxisAlignment: .center,
        spacing: 7,
        children: [
          ImageIcon(
            AssetImage(categoryModel.categoryIcon),
            color: isSelected == index
                ? context.colorScheme.scrim
                : context.colorScheme.primary,
          ),
          Text(
            context.appLocalizationProvider.defultAppLaguage == 'en'
                ? categoryModel.categoryNameEN
                : categoryModel.categoryNameAR,
            style: isSelected == index
                ? context.textTheme.displayMedium!.copyWith(
                    color: context.colorScheme.scrim,
                  )
                : context.textTheme.displayMedium,
          ),
        ],
      ),
    );
  }
}

class CustomCategoryItem2 extends StatelessWidget {
  const CustomCategoryItem2({
    super.key,
    required this.categoryModel,
    required this.isSelected,
    required this.index,
  });

  final CategoryModel categoryModel;
  final int isSelected;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.all(12),
      constraints: BoxConstraints(minWidth: 100),
      height: 50,
      decoration: BoxDecoration(
        color: isSelected == index
            ? context.colorScheme.primary
            : context.appThemeProvider.themeMode == ThemeMode.dark
            ? context.colorScheme.surface
            : context.colorScheme.scrim,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected == index
              ? Colors.transparent
              : context.colorScheme.onPrimary,
    
          width: 1.5,
        ),
      ),
    
      child: Row(
        mainAxisAlignment: .center,
        spacing: 7,
        children: [
          ImageIcon(
            AssetImage(categoryModel.categoryIcon),
            color: isSelected == index
                ? context.colorScheme.scrim
                : context.colorScheme.primary,
          ),
          Text(
            context.appLocalizationProvider.defultAppLaguage == 'en'
                ? categoryModel.categoryNameEN
                : categoryModel.categoryNameAR,
            style: isSelected == index
                ? context.textTheme.displayMedium!.copyWith(
                    color: context.colorScheme.scrim,
                  )
                : context.textTheme.displayMedium,
          ),
        ],
      ),
    );
  }
}

//   Tab(
//     child: Row(
//       children: [
//         ImageIcon(
//           AssetImage(Assets.assetsImagesAuthIconsEmail),
//         ),
//         Text(
//           context.appLocalizations!.category_all,
//           style: context.textTheme.bodySmall,
//         ),
//       ],
//     ),
//   ),
//   Tab(
//     child: Row(
//       children: [
//         ImageIcon(
//           AssetImage(Assets.assetsImagesAuthIconsEmail),
//         ),
//         Text(
//           context.appLocalizations!.category_sport,
//           style: context.textTheme.bodySmall,
//         ),
//       ],
//     ),
//   ),
//   Tab(
//     child: Row(
//       children: [
//         ImageIcon(
//           AssetImage(Assets.assetsImagesAuthIconsEmail),
//         ),
//         Text(
//           context.appLocalizations!.category_birthday,
//           style: context.textTheme.bodySmall,
//         ),
//       ],
//     ),
//   ),
//   Tab(
//     child: Row(
//       children: [
//         ImageIcon(
//           AssetImage(Assets.assetsImagesAuthIconsEmail),
//         ),
//         Text(
//           context.appLocalizations!.category_book_club,
//           style: context.textTheme.bodySmall,
//         ),
//       ],
//     ),
//   ),
