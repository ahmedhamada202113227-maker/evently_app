import 'package:flutter/material.dart';

abstract class AppColorsGemini {
  Color get mainColor;
  Color get background;
  Color get mainTxt;
  Color get secTxt;
  Color get inputs;
  Color get disable;
  Color get error;
  Color get stroke;
  Color get withe;
  Color get black;
  Brightness get brightness;
}

class LightColorsGemini extends AppColorsGemini {
  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get mainColor => const Color(0xff0E3A99); // Main color

  @override
  Color get disable => const Color(0xffB9B9B9); // disable primary

  @override
  Color get mainTxt => const Color(0xff1C1C1C); // main text

  @override
  Color get secTxt => const Color(0xff686868); // Sec text

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get stroke => const Color(0xffF0F0F0); // borders

  @override
  Color get background => const Color(0xffF4F7FF); // Background

  @override
  Color get inputs => const Color(0xffFFFFFF);

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;
}

class DarkColorsGemini extends AppColorsGemini {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get mainColor => const Color(0xff457AED); // Main color

  @override
  Color get disable => const Color(0xffB9B9B9); // disable

  @override
  Color get mainTxt => const Color(0xffFFFFFF); // main text

  @override
  Color get secTxt => const Color(0xffD6D6D6); // sec text

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get stroke => const Color(0xff002D8F); // borders

  @override
  Color get background => const Color(0xff000F30); // Background

  @override
  Color get inputs => const Color(0xff001440);

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;
}

// abstract class AppColors {
//   // Scaffold BG
//   Color get scaffoldBG;
//   // App Bar
//   Color get tertiaryFixedAppBarTxtColor;
//   Color get onTertiaryFixedAppBarLeadingImageIconColor;
//   Color get onTertiaryFixedVariantAppBarActionsImagesIconColor;
//   // Bottom NavBar
//   Color get bottomNavBarBGColor;
//   Color get bottomNavBarActiveLabelTxtColor;
//   Color get bottomNavBarUnactiveLabelTxtColor;
//   Color get bottomNavBarActiveImageIconColor;
//   Color get bottomNavBarUnActiveImageIconColor;
//   // Text
//   Color get splashHeadlinesTxtColor;
//   Color get splashSubHeadlinesTxtColor;
//   Color get onboardingheadlinesTxtColor;
//   Color get onboardingSubheadlinesTxtColor;
//   Color get authHeadlinesTxtColor;
//   Color get authSubHeadlinesTxtColor;
//   Color get primaryTxtColor;
//   Color get secondaryTxtColor;
//   Color get thirdlyTxtColor;
//   // Selection Choices
//   Color get selectionChoicesHeadLinetxt;
//   Color get selectionChoicesActivetxt;
//   Color get selectionChoicesUnActivetxt;
//   Color
//   get selectionChoicesActiveImgIconColor; // all ImagesIcons at Active case
//   Color
//   get selectionChoicesUnActiveImgIconColor; // all ImagesIcons at UnActive case
//   Color get selectionChoicesActiveBG;
//   Color get selectionChoicesUnActiveBG;
//   Color get selectionChoicesActiveBorderSide;
//   Color get selectionChoicesUnActiveBGBorderSide;
//   //
//   Color get activeIcons;
//   Color get unActiveIcons;
//   // Text Field
//   Color get textFieldFilledColor;
//   Color get textFieldBorderSideColor;
//   Color get textFieldHintTxtColor;
//   Color get textFieldLabelTxtColor;
//   Color get textFieldPrefixIconColor;
//   Color get textFieldSuffixIconColor;
//   // Image Icons
//   Color get surfaceDimImgIconColor; // all ImagesIcons
//   // Buttons
//   Color get primaryButtonsBGColor;
//   Color get primaryButtonsBorderSideColor;
//   Color get primaryButtonsTextColor;
//   Color get primaryButtonsImageIconColor;
//   Color get primaryFixedSecondaryButtonsBGColor;
//   Color get primaryFixedSecondaryButtonsBorderSideColor;
//   Color get primaryFixedSecondaryButtonsTextColor;
//   Color get primaryFixedSecondaryButtonsImageIconColor;
//   // Containers / Cards
//   Color get primaryContainersBGColor;
//   Color get secondaryContainersBGColor;
//   Color get thirdlyContainersBGColor;
//   Color get primaryContainersBorderSideColor;
//   Color get secondaryContainersBorderSideColor;
//   Color get thirdlyContainersBorderSideColor;
//   Color get primaryContainerstxtColor;
//   Color get secondaryContainerstxtColor;
//   Color get thirdlyContainerstxtColor;
//   // Dots Indicators
//   Color get dotsIndicatorActiveColor;
//   Color get dotsIndicatorUnActiveColor;
//   // Dividers
//   Color get dividersColor;
//   //
//   Color get primary;
//   Color get secondary;
//   Color get error;
//   Color get onError;
//   Brightness get brightness;
// }

// class LightColors extends AppColors {
//   @override
//   Brightness get brightness => Brightness.light;

//   @override
//   Color get scaffoldBG => Color(0xffF4F7FF);

//   @override
//   Color get onTertiaryFixedVariantAppBarActionsImagesIconColor =>
//       Color(0xff0E3A99);

//   @override
//   Color get tertiaryFixedAppBarTxtColor => Color(0xff1C1C1C);

//   @override
//   Color get onTertiaryFixedAppBarLeadingImageIconColor => Color(0xff0E3A99);

//   @override
//   Color get bottomNavBarBGColor => Color(0xffF4F7FF);

//   @override
//   Color get bottomNavBarActiveImageIconColor => Color(0xff0E3A99);

//   @override
//   Color get bottomNavBarActiveLabelTxtColor => Color(0xff0E3A99);

//   @override
//   Color get bottomNavBarUnactiveLabelTxtColor => Color(0xffB9B9B9);

//   @override
//   Color get bottomNavBarUnActiveImageIconColor => Color(0xffB9B9B9);

//   @override
//   Color get splashHeadlinesTxtColor => Color(0xff0E3A99);

//   @override
//   Color get splashSubHeadlinesTxtColor => Color(0xff7B7B7B);

//   @override
//   Color get primaryTxtColor => Color(0xff1C1C1C);

//   @override
//   Color get secondaryTxtColor => Color(0xff7B7B7B);

//   @override
//   Color get thirdlyTxtColor => Color(0xff);

//   @override
//   Color get onboardingheadlinesTxtColor => Color(0xff1C1C1C);

//   @override
//   Color get onboardingSubheadlinesTxtColor => Color(0xff686868);

//   @override
//   Color get authHeadlinesTxtColor => Color(0xff0E3A99);

//   @override
//   Color get authSubHeadlinesTxtColor => Color(0xff686868);

//   @override
//   Color get activeIcons => Color(0xff);

//   @override
//   Color get unActiveIcons => Color(0xff);

//   @override
//   Color get dividersColor => Color(0xffF0F0F0);

//   @override
//   Color get dotsIndicatorActiveColor => Color(0xff0E3A99);

//   @override
//   Color get dotsIndicatorUnActiveColor => Color(0xffB9B9B9);

//   @override
//   Color get primaryButtonsBGColor => Color(0xff0E3A99);

//   @override
//   Color get primaryButtonsBorderSideColor => Color(0xff0E3A99);

//   @override
//   Color get primaryButtonsImageIconColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryButtonsTextColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryFixedSecondaryButtonsBGColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryFixedSecondaryButtonsBorderSideColor => Color(0xffF0F0F0);

//   @override
//   Color get primaryFixedSecondaryButtonsImageIconColor => Color(0xff0E3A99);

//   @override
//   Color get primaryFixedSecondaryButtonsTextColor => Color(0xff0E3A99);

//   @override
//   Color get primaryContainersBGColor => Color(0xff0E3A99);

//   @override
//   Color get primaryContainersBorderSideColor => Color(0xff0E3A99);

//   @override
//   Color get primaryContainerstxtColor => Color(0xffFFFFFF);

//   @override
//   Color get secondaryContainersBGColor => Color(0xffFFFFFF);

//   @override
//   Color get secondaryContainersBorderSideColor => Color(0xffF0F0F0);

//   @override
//   Color get secondaryContainerstxtColor => Color(0xff0E3A99);

//   @override
//   Color get thirdlyContainersBGColor => Color(0xffF4F7FF);

//   @override
//   Color get thirdlyContainersBorderSideColor => Color(0xffF0F0F0);

//   @override
//   Color get thirdlyContainerstxtColor => Color(0xff1C1C1C);

//   @override
//   Color get surfaceDimImgIconColor => Color(0xff0E3A99);

//   @override
//   Color get selectionChoicesHeadLinetxt => Color(0xff0E3A99);

//   @override
//   Color get selectionChoicesActiveImgIconColor => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesUnActiveImgIconColor => Color(0xff0E3A99);

//   @override
//   Color get selectionChoicesActiveBG => Color(0xff0E3A99);

//   @override
//   Color get selectionChoicesUnActiveBG => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesActiveBorderSide => Color(0xff0E3A99);

//   @override
//   Color get selectionChoicesUnActiveBGBorderSide => Color(0xffF0F0F0);

//   @override
//   Color get selectionChoicesActivetxt => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesUnActivetxt => Color(0xff1C1C1C);

//   @override
//   Color get textFieldFilledColor => Color(0xffFFFFFF);

//   @override
//   Color get textFieldBorderSideColor => Color(0xffF0F0F0);

//   @override
//   Color get textFieldHintTxtColor => Color(0xff686868);

//   @override
//   Color get textFieldLabelTxtColor => Color(0xff686868);

//   @override
//   Color get textFieldPrefixIconColor => Color(0xff686868);

//   @override
//   Color get textFieldSuffixIconColor => Color(0xff686868);

//   @override
//   // TODO: implement secondary
//   Color get secondary => Color(0xff);

//   @override
//   Color get primary => Color(0xff0E3A99);

//   @override
//   // TODO: implement error
//   Color get error => Color(0xff);

//   @override
//   // TODO: implement onError
//   Color get onError => Color(0xff);
// }

// // ----------------------------------------------------------------------

// class DarkColors extends AppColors {
//   @override
//   Brightness get brightness => Brightness.dark;

//   @override
//   Color get scaffoldBG => Color(0xff000F30);

//   @override
//   Color get onTertiaryFixedVariantAppBarActionsImagesIconColor =>
//       Color(0xff457AED);

//   @override
//   Color get tertiaryFixedAppBarTxtColor => Color(0xffFFFFFF);

//   @override
//   Color get onTertiaryFixedAppBarLeadingImageIconColor => Color(0xffFFFFFF);

//   @override
//   Color get bottomNavBarBGColor => Color(0xff000F30);

//   @override
//   Color get bottomNavBarActiveImageIconColor => Color(0xff457AED);

//   @override
//   Color get bottomNavBarActiveLabelTxtColor => Color(0xff457AED);

//   @override
//   Color get bottomNavBarUnactiveLabelTxtColor => Color(0xffB9B9B9);

//   @override
//   Color get bottomNavBarUnActiveImageIconColor => Color(0xffB9B9B9);

//   @override
//   Color get splashHeadlinesTxtColor => Color(0xff457AED);

//   @override
//   Color get splashSubHeadlinesTxtColor => Color(0xffD6D6D6);

//   @override
//   Color get primaryTxtColor => Color(0xffFFFFFF);

//   @override
//   Color get secondaryTxtColor => Color(0xffD6D6D6);

//   @override
//   Color get thirdlyTxtColor => Color(0xff);

//   @override
//   Color get onboardingheadlinesTxtColor => Color(0xffFFFFFF);

//   @override
//   Color get onboardingSubheadlinesTxtColor => Color(0xffD6D6D6);

//   @override
//   Color get authHeadlinesTxtColor => Color(0xff457AED);

//   @override
//   Color get authSubHeadlinesTxtColor => Color(0xff457AED);

//   @override
//   Color get activeIcons => Color(0xff);

//   @override
//   Color get unActiveIcons => Color(0xff);

//   @override
//   Color get dividersColor => Color(0xff457AED);

//   @override
//   Color get dotsIndicatorActiveColor => Color(0xff457AED);

//   @override
//   Color get dotsIndicatorUnActiveColor => Color(0xffF4F7FF);

//   @override
//   Color get primaryButtonsBGColor => Color(0xff457AED);

//   @override
//   Color get primaryButtonsBorderSideColor => Color(0xff457AED);

//   @override
//   Color get primaryButtonsImageIconColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryButtonsTextColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryFixedSecondaryButtonsBGColor => Color(0xff000F30);

//   @override
//   Color get primaryFixedSecondaryButtonsBorderSideColor => Color(0xff002D8F);

//   @override
//   Color get primaryFixedSecondaryButtonsImageIconColor => Color(0xffFFFFFF);

//   @override
//   Color get primaryFixedSecondaryButtonsTextColor => Color(0xff457AED);

//   @override
//   Color get primaryContainersBGColor => Color(0xff457AED);

//   @override
//   Color get primaryContainersBorderSideColor => Color(0xff457AED);

//   @override
//   Color get primaryContainerstxtColor => Color(0xffFFFFFF);

//   @override
//   Color get secondaryContainersBGColor => Color(0xff001440);

//   @override
//   Color get secondaryContainersBorderSideColor => Color(0xff457AED);

//   @override
//   Color get secondaryContainerstxtColor => Color(0xffFFFFFF);

//   @override
//   Color get thirdlyContainersBGColor => Color(0xff000F30);

//   @override
//   Color get thirdlyContainersBorderSideColor => Color(0xff002D8F);

//   @override
//   Color get thirdlyContainerstxtColor => Color(0xffFFFFFF);

//   @override
//   Color get surfaceDimImgIconColor => Color(0xffF4F7FF);

//   @override
//   Color get selectionChoicesHeadLinetxt => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesActiveImgIconColor => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesUnActiveImgIconColor => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesActiveBG => Color(0xff457AED);

//   @override
//   Color get selectionChoicesUnActiveBG => Color(0xff001440);

//   @override
//   Color get selectionChoicesActiveBorderSide => Color(0xff457AED);

//   @override
//   Color get selectionChoicesUnActiveBGBorderSide => Color(0xff002D8F);

//   @override
//   Color get selectionChoicesActivetxt => Color(0xffFFFFFF);

//   @override
//   Color get selectionChoicesUnActivetxt => Color(0xffFFFFFF);

//   @override
//   Color get textFieldFilledColor => Color(0xff001440);

//   @override
//   Color get textFieldBorderSideColor => Color(0xff457AED);

//   @override
//   Color get textFieldHintTxtColor => Color(0xffD6D6D6);

//   @override
//   Color get textFieldLabelTxtColor => Color(0xffD6D6D6);

//   @override
//   Color get textFieldPrefixIconColor => Color(0xffD6D6D6);

//   @override
//   Color get textFieldSuffixIconColor => Color(0xffD6D6D6);

//   @override
//   // TODO: implement secondary
//   Color get secondary => Color(0xff);

//   @override
//   Color get primary => Color(0xff457AED);

//   @override
//   // TODO: implement error
//   Color get error => Color(0xff);

//   @override
//   // TODO: implement onError
//   Color get onError => Color(0xff);
// }
