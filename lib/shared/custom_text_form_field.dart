import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
  });

  final String hintText;
  final Widget prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(context).textTheme.labelSmall,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: FittedBox(fit: .scaleDown, child: prefixIcon),
        suffixIcon: FittedBox(fit: .scaleDown, child: suffixIcon),
      ),
    );
  }
}
