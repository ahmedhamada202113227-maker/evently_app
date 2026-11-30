import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class ActiveTheme extends StatelessWidget {
  const ActiveTheme({super.key, required this.iconImage, this.onPressed});

  final String iconImage;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(context.colorScheme.primary),
        fixedSize: WidgetStatePropertyAll(Size(60, 40)),
      ),

      child: Center(
        child: ImageIcon(
          AssetImage(iconImage),
          color: context.colorScheme.scrim,
        ),
      ),
    );
  }
}
