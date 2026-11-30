import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class OneCardItemOfHorizontalCategories extends StatefulWidget {
  const OneCardItemOfHorizontalCategories({
    super.key,

    required this.text,
    required this.img,
    required this.isSelected,
    this.onTap,
  });

  final String text;
  final String img;
  final bool isSelected;
  final void Function()? onTap;

  @override
  State<OneCardItemOfHorizontalCategories> createState() =>
      _OneCardItemOfHorizontalCategoriesState();
}

class _OneCardItemOfHorizontalCategoriesState
    extends State<OneCardItemOfHorizontalCategories> {
  @override
  Widget build(BuildContext context) {
    return widget.isSelected == true
        ? ActiveSelectionCategory(img: widget.img, text: widget.text)
        : InkWell(
            onTap: widget.onTap,
            child: UnActiveSelectionCategory(
              img: widget.img,
              text: widget.text,
            ),
          );
  }
}

class ActiveSelectionCategory extends StatelessWidget {
  const ActiveSelectionCategory({
    super.key,

    required this.img,
    required this.text,
  });

  final String img;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 100),
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: context.colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colorScheme.onPrimary),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        child: Row(
          spacing: 7,
          mainAxisAlignment: .center,
          children: [
            ImageIcon(
              AssetImage(img),
              color: context.appThemeProvider.themeMode == ThemeMode.dark
                  ? context.colorScheme.scrim
                  : context.colorScheme.scrim,
            ),
            Text(
              text,
              style: TextStyle(
                color: context.appThemeProvider.themeMode == ThemeMode.dark
                    ? context.colorScheme.scrim
                    : context.colorScheme.scrim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UnActiveSelectionCategory extends StatelessWidget {
  const UnActiveSelectionCategory({
    super.key,
    required this.img,
    required this.text,
  });

  final String img;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 100),
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: context.appThemeProvider.themeMode == ThemeMode.dark
            ? context.colorScheme.surface
            : context.colorScheme.scrim,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colorScheme.onPrimary),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        child: Row(
          spacing: 7,
          mainAxisAlignment: .center,
          children: [
            ImageIcon(
              AssetImage(img),
              color: context.appThemeProvider.themeMode == ThemeMode.dark
                  ? context.colorScheme.primary
                  : context.colorScheme.primary,
            ),
            Text(
              text,
              style: TextStyle(
                color: context.appThemeProvider.themeMode == ThemeMode.dark
                    ? context.colorScheme.scrim
                    : context.colorScheme.shadow,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
