import 'package:flutter/widgets.dart';

class AppLocalizationProvider extends ChangeNotifier {
  String defultAppLaguage = 'en';

  void changeAppLanguage(String language) {
    if (defultAppLaguage == language) {
      return;
    }
    defultAppLaguage = language;
    notifyListeners();
  }
}
