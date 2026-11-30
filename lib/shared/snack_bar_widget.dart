import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

class SnackBarWidget {
  static void show({
    required BuildContext context,
    required AnimatedSnackBarType animatedSnackBarType,
    required String massage,
  }) {
    AnimatedSnackBar.material(
      massage,
      type: animatedSnackBarType,
    ).show(context);
  }
}
