import 'package:flutter/widgets.dart';

class AppProvider extends ChangeNotifier {
   String? userModel;

  void displayUserName(String user) {
    userModel = user;
    notifyListeners();
  }
}
