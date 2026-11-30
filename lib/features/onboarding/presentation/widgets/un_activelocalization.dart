import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class UnActivelocalization extends StatelessWidget {
  const UnActivelocalization({super.key, required this.text, this.onPressed});

  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(context.colorScheme.scrim),
        foregroundColor: WidgetStatePropertyAll(context.colorScheme.primary),
        side: WidgetStatePropertyAll(
          BorderSide(color: context.colorScheme.onPrimary , ),
        ),
        textStyle: WidgetStatePropertyAll(context.textTheme.displaySmall),
      ),
      child: Center(child: Text(text)),
    );
  }
}
