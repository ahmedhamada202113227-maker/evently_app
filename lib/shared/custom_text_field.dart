import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

typedef Validator = String? Function(String?)?;
typedef OnChange = void Function(String)?;

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.maxLines,
    this.textStyle,
    required this.hintTxt,
    this.hoverColor,
    this.labelTxt,
    this.filled,
    this.filledColor,
    this.cursorHeight,
    this.cursorColor,
    this.cursorErrorColor,
    this.cursorWidth,
    this.textInputType,
    this.obscureText,
    this.obscuringCharacter,
    this.hintStyle,
    this.preFixIcon,
    this.suFFixIcon,
    this.controller,
    this.validator,
    this.onChange,
    this.contentPadding,
  });
  final int? maxLines;
  final TextStyle? textStyle;
  final String hintTxt;
  final String? labelTxt;
  final Color? hoverColor;
  final Color? filledColor;
  final bool? filled;
  final Color? cursorColor;
  final Color? cursorErrorColor;
  final double? cursorWidth;
  final double? cursorHeight;
  final TextInputType? textInputType;
  final bool? obscureText;
  final String? obscuringCharacter;
  final TextStyle? hintStyle;
  final Widget? preFixIcon;
  final Widget? suFFixIcon;
  final TextEditingController? controller;
  final Validator? validator;
  final OnChange? onChange;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      contextMenuBuilder: (context, editableTextState) {
        final buttonItems = editableTextState.contextMenuButtonItems;
        return AdaptiveTextSelectionToolbar(
          anchors: editableTextState.contextMenuAnchors,
          children: buttonItems.map((buttonItem) {
            return TextButton(
              style: TextButton.styleFrom(
                backgroundColor: const Color(
                  0xFF1E293B,
                ), // Toolbar button background
                foregroundColor:
                    Colors.white, // Text color (Cut, Copy, Paste, Select all)
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              onPressed: buttonItem.onPressed,
              child: Text(
                AdaptiveTextSelectionToolbar.getButtonLabel(
                  context,
                  buttonItem,
                ),
              ),
            );
          }).toList(),
        );
      },
      style:
          textStyle ??
          context.textTheme.labelLarge!.copyWith(
            color: context.appThemeProvider.themeMode.isDark
                ? context.colorScheme.scrim
                : context.colorScheme.shadow,
          ),

      controller: controller,
      validator: validator,
      onChanged: onChange,
      maxLines: maxLines ?? 1,
      cursorHeight: cursorHeight ?? 20,
      cursorColor: cursorColor,
      cursorErrorColor: cursorErrorColor ?? Colors.red,
      cursorWidth: cursorWidth ?? 2.0,
      keyboardType: textInputType ?? .text,
      obscureText: obscureText ?? false,
      obscuringCharacter: obscuringCharacter ?? '*',

      decoration: InputDecoration(
        contentPadding: contentPadding,
        hoverColor: hoverColor ?? context.colorScheme.primary.withAlpha(80),
        hintText: hintTxt,
        hintStyle: hintStyle,
        labelText: labelTxt,
        filled: filled,
        fillColor: filledColor,
        prefixIcon: preFixIcon == null
            ? null
            : FittedBox(fit: BoxFit.scaleDown, child: preFixIcon),
        suffixIcon: suFFixIcon == null
            ? null
            : FittedBox(fit: BoxFit.scaleDown, child: suFFixIcon),
      ),
    );
  }
}
