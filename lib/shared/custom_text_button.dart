import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key, required this.txt, this.onPressed});

  final String txt;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        fixedSize: Size(.infinity, 54),
        textStyle: context.textTheme.headlineSmall,
        foregroundColor: context.colorScheme.scrim,
      ),
      child: Text(txt),
    );
  }
}




class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.widget, this.onPressed});

  final Widget widget;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        fixedSize: Size(.infinity, 54),
        textStyle: context.textTheme.headlineSmall,
        foregroundColor: context.colorScheme.scrim,
      ),
      child: widget
    );
  }
}


