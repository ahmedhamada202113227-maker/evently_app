import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';

class Apptheme {
  // appColorsGemini appColors;
  AppColorsGemini appColorsGemini;
  Apptheme({required this.appColorsGemini});

  // scaffold 👍
  // bottom nav bar 👍
  // app bar 👎
  // containers 👎
  // selection choices 👎
  // text Fields 👍
  // buttons (primary 👍 & secondary 👎)

  ThemeData get themeData => ThemeData(
    primaryColor: appColorsGemini.mainColor,
    scaffoldBackgroundColor: appColorsGemini.background,
    chipTheme: ChipThemeData(),
    carouselViewTheme: CarouselViewThemeData(),
    floatingActionButtonTheme: FloatingActionButtonThemeData(),
    brightness: appColorsGemini.brightness,
    // --------------------------------------------------------------------------
    // ---------------------------- ((Color Scheme)) ----------------------------
    // --------------------------------------------------------------------------
    colorScheme: ColorScheme(
      brightness: appColorsGemini.brightness,
      primary: appColorsGemini.mainColor,
      surface: appColorsGemini.background,
      secondary: appColorsGemini.mainTxt,
      onSecondary: appColorsGemini.secTxt,
      onSurface: appColorsGemini.inputs,
      onPrimary: appColorsGemini.stroke,
      onError: appColorsGemini.disable,
      error: appColorsGemini.error,
      shadow: appColorsGemini.black,
      scrim: appColorsGemini.withe,
      /////////////////////////////////////////////////////////////////////////////
      // primary: appColors.primary,
      // onPrimary: appColors.primary,
      // secondary: appColors.secondary,
      // onSecondary: appColors.secondary,
      // surface: appColors.primary,
      // onSurface: appColors.primary,
      // error: appColors.error,
      // onError: appColors.onError,
      // // ------------------------------- app bar -------------------------------
      // tertiaryFixed: appColors.tertiaryFixedAppBarTxtColor,
      // onTertiaryFixed: appColors.onTertiaryFixedAppBarLeadingImageIconColor,
      // onTertiaryFixedVariant:
      //     appColors.onTertiaryFixedVariantAppBarActionsImagesIconColor,
      // // ----------------------------- containers ------------------------------
      // // TODO : text color of containers
      // primaryContainer: appColors.primaryContainersBGColor,
      // secondaryContainer: appColors.secondaryContainersBGColor,
      // tertiaryContainer: appColors.thirdlyContainersBGColor,
      // onPrimaryContainer: appColors.primaryContainersBorderSideColor,
      // onSecondaryContainer: appColors.secondaryContainersBorderSideColor,
      // onTertiaryContainer: appColors.thirdlyContainersBorderSideColor,
      // // -------------------------- selection choices --------------------------
      // surfaceTint: appColors.selectionChoicesHeadLinetxt,
      // surfaceContainerHigh: appColors.selectionChoicesActiveBG,
      // surfaceContainerHighest: appColors.selectionChoicesUnActiveBG,
      // surfaceContainerLow: appColors.selectionChoicesActiveImgIconColor,
      // surfaceContainerLowest: appColors.selectionChoicesUnActiveBGBorderSide,
      // surfaceVariant: appColors.selectionChoicesActiveImgIconColor,
      // onSurfaceVariant: appColors.selectionChoicesUnActiveImgIconColor,
      // inverseSurface: appColors.selectionChoicesActivetxt,
      // onInverseSurface: appColors.selectionChoicesUnActivetxt,
      // // secondary buttons
      // primaryFixed: appColors.primaryFixedSecondaryButtonsBGColor,
      // onPrimaryFixed: appColors.primaryFixedSecondaryButtonsBorderSideColor,
      // primaryFixedDim: appColors.primaryFixedSecondaryButtonsImageIconColor,
      // inversePrimary: appColors.primaryButtonsTextColor,
      // // -------------------------- dots indicator --------------------------
      // outline: appColors.dotsIndicatorActiveColor,
      // outlineVariant: appColors.dotsIndicatorUnActiveColor,
    ),
    // textSelectionTheme: TextSelectionThemeData(),
    // unselectedWidgetColor: Color(0xff),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: const Color(0xFF000F30), // Dark dialog background
      headerBackgroundColor: appColorsGemini.mainColor,
      headerForegroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: appColorsGemini.stroke),
      ),
      dayForegroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        if (states.contains(WidgetState.disabled)) return Colors.white38;
        return Colors.white;
      }),
      dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return appColorsGemini.mainColor;
        }
        return null;
      }),
      todayForegroundColor: WidgetStatePropertyAll(appColorsGemini.mainColor),
      todayBorder: BorderSide(color: appColorsGemini.mainColor),
      yearForegroundColor: const WidgetStatePropertyAll(Colors.white),
      weekdayStyle: const TextStyle(color: Colors.white70),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: appColorsGemini.mainColor,
      ),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.white70),
    ),

    timePickerTheme: TimePickerThemeData(
      backgroundColor: const Color(0xFF000F30),
      dialBackgroundColor: const Color(0xFF091A42),
      dialHandColor: appColorsGemini.mainColor,
      dialTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        return Colors.white70;
      }),
      hourMinuteColor: const Color(0xFF091A42),
      hourMinuteTextColor: Colors.white,
      dayPeriodColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return appColorsGemini.background;
        }
        return const Color(0xFF091A42);
      }),
      dayPeriodTextColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: appColorsGemini.stroke),
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: appColorsGemini.mainColor,
      ),
      cancelButtonStyle: TextButton.styleFrom(foregroundColor: Colors.white70),
    ),
    primaryTextTheme: TextTheme(),
    textTheme: TextTheme(
      titleLarge: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
      titleMedium: AppStyles.semiBold22.copyWith(
        color: appColorsGemini.mainTxt,
      ),
      titleSmall: AppStyles.semiBold20.copyWith(color: appColorsGemini.mainTxt),

      headlineLarge: AppStyles.semiBold16.copyWith(
        color: appColorsGemini.mainTxt,
      ),
      headlineMedium: AppStyles.semiBold14.copyWith(
        color: appColorsGemini.mainTxt,
      ),
      headlineSmall: AppStyles.medium20.copyWith(
        color: appColorsGemini.mainTxt,
      ),

      displayLarge: AppStyles.medium18.copyWith(color: appColorsGemini.mainTxt),
      displayMedium: AppStyles.medium16.copyWith(
        color: appColorsGemini.mainTxt,
      ),
      displaySmall: AppStyles.medium14.copyWith(color: appColorsGemini.mainTxt),

      bodyLarge: AppStyles.medium12.copyWith(color: appColorsGemini.mainTxt),
      // bodyMedium: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
      // bodySmall: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),

      // labelLarge: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
      // labelMedium: AppStyles.semiBold24.copyWith(
      //   color: appColorsGemini.mainTxt,
      // ),
      // labelSmall: AppStyles.semiBold24.copyWith(color: appColorsGemini.mainTxt),
    ),
    // --------------------------------------------------------------------------
    // ------------------------ ((bottom Navigation Bar)) -----------------------
    // --------------------------------------------------------------------------
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appColorsGemini.background,
      selectedItemColor: appColorsGemini.mainColor,
      unselectedItemColor: appColorsGemini.disable,
      selectedIconTheme: IconThemeData(color: appColorsGemini.mainColor),
      unselectedIconTheme: IconThemeData(color: appColorsGemini.disable),
      selectedLabelStyle: TextStyle(
        color: appColorsGemini.mainColor,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(color: appColorsGemini.disable),

      type: .fixed,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      enableFeedback: true,
      // // elevation: 10,
    ),
    // --------------------------------------------------------------------------
    // ------------------------------- ((cards)) --------------------------------
    // --------------------------------------------------------------------------
    cardTheme: CardThemeData(color: appColorsGemini.mainColor),
    // --------------------------------------------------------------------------
    // ------------------------------- ((Icons)) --------------------------------
    // --------------------------------------------------------------------------
    iconTheme: IconThemeData(color: appColorsGemini.mainColor, size: 30),
    // --------------------------------------------------------------------------
    // ---------------------------- ((text buttons)) ----------------------------
    // --------------------------------------------------------------------------
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(appColorsGemini.mainColor),
        foregroundColor: WidgetStatePropertyAll(appColorsGemini.mainColor),
        side: WidgetStatePropertyAll(BorderSide(color: appColorsGemini.stroke)),
        shape: WidgetStatePropertyAll(
          ContinuousRectangleBorder(
            side: BorderSide(color: appColorsGemini.stroke, width: 1.7),
            borderRadius: BorderRadiusGeometry.circular(16),
          ),
        ),
        iconColor: WidgetStatePropertyAll(appColorsGemini.mainTxt),
        textStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 20, fontWeight: .w500),
        ),
        iconSize: WidgetStatePropertyAll(20),
        fixedSize: WidgetStatePropertyAll(Size(100, 40)),
        elevation: WidgetStatePropertyAll(1),
        overlayColor: WidgetStatePropertyAll(
          appColorsGemini.mainColor.withValues(alpha: 0.5, blue: 0.8),
        ),
        // shadowColor: WidgetStatePropertyAll(appColorsGemini.disable)
      ),
    ),
    // --------------------------------------------------------------------------
    // ---------------------------- ((Icon buttons)) ----------------------------
    // --------------------------------------------------------------------------
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(Colors.transparent),
        foregroundColor: WidgetStatePropertyAll(appColorsGemini.mainColor),
        // side: WidgetStatePropertyAll(BorderSide(color: appColorsGemini.stroke)),
        shape: WidgetStatePropertyAll(
          CircleBorder(eccentricity: BorderSide.strokeAlignCenter),
        ),
        iconColor: WidgetStatePropertyAll(appColorsGemini.mainTxt),
        textStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 20, fontWeight: .w500),
        ),
        iconSize: WidgetStatePropertyAll(20),
        fixedSize: WidgetStatePropertyAll(Size(40, 40)),
        // elevation: WidgetStatePropertyAll(1),
        overlayColor: WidgetStatePropertyAll(
          appColorsGemini.mainColor.withValues(alpha: 0.5, blue: 0.8),
        ),
        // shadowColor: WidgetStatePropertyAll(appColorsGemini.disable)
      ),
    ),
    // --------------------------------------------------------------------------
    // ---------------------------- ((outlined Button)) ----------------------------
    // --------------------------------------------------------------------------
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: appColorsGemini.background,
        foregroundColor: appColorsGemini.mainColor,
        fixedSize: Size(.infinity, 54),
        iconSize: 20,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        side: BorderSide(color: appColorsGemini.mainColor),
      ),
    ),
    // --------------------------------------------------------------------------
    // ------------------------------ ((text Fields)) ---------------------------
    // --------------------------------------------------------------------------
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColorsGemini.inputs,
      hintStyle: TextStyle(
        color: appColorsGemini.secTxt,
        fontSize: 16,
        fontWeight: .w300,
      ),
      contentPadding: EdgeInsets.zero,
      prefixIconColor: appColorsGemini.disable,
      suffixIconColor: appColorsGemini.disable,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsGemini.stroke, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsGemini.stroke, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: appColorsGemini.stroke, width: 2),
      ),
    ),
    // --------------------------------------------------------------------------
    // ------------------------------- ((Dividers)) -----------------------------
    // --------------------------------------------------------------------------
    dividerTheme: DividerThemeData(
      color: appColorsGemini.mainColor,
      endIndent: 10,
      indent: 10,
      thickness: 2,
    ),
  );
}
