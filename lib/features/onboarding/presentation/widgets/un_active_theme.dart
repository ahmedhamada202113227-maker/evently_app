import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class UnActiveTheme extends StatelessWidget {
  const UnActiveTheme({super.key, required this.iconImage, this.onPressed});

  final String iconImage;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed:onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(context.colorScheme.scrim),
        foregroundColor: WidgetStatePropertyAll(context.colorScheme.primary),
        side: WidgetStatePropertyAll(
          BorderSide(color: context.colorScheme.onPrimary),
        ),
        fixedSize: WidgetStatePropertyAll(Size(60, 40)),
      ),

      child: ImageIcon(
        AssetImage(iconImage),
        color: context.colorScheme.primary,
      ),
    );
  }
}
