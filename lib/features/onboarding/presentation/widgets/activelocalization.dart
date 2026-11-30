import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class Activelocalization extends StatelessWidget {
  const Activelocalization({super.key, required this.text, this.onPressed});

  final String text;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(context.colorScheme.primary),
        foregroundColor: WidgetStatePropertyAll(context.colorScheme.scrim),
        textStyle: WidgetStatePropertyAll(context.textTheme.displaySmall),
      ),
      child: Center(child: Text(text)),
    );
  }
}
