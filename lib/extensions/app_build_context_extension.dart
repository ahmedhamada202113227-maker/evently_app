import 'package:evently_app/providers/app_config_provider.dart';
import 'package:evently_app/providers/app_localization_provider.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

extension AppBuildContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  // Padding get padding => const Padding(padding: EdgeInsets.zero);
  ScrollBehavior get scrollConfigurationBehavior =>
      ScrollConfiguration.of(this);
  AppThemeProvider get appThemeProvider =>
      Provider.of<AppThemeProvider>(this, listen: false);
  AppLocalizationProvider get appLocalizationProvider =>
      Provider.of<AppLocalizationProvider>(this, listen: false);
  AppLocalizations? get appLocalizations => AppLocalizations.of(this);
  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;
}
