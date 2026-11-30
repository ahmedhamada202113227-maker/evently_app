import 'package:flutter/material.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key, this.onPress, required this.icon});

  final void Function()? onPress;
  final Widget icon;
  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPress, icon: icon);
  }
}
