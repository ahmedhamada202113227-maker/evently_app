import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class CustomRowOfChooseTimeAndDate extends StatelessWidget {
  const CustomRowOfChooseTimeAndDate({
    super.key,
    required this.headerImg,
    required this.headerTxt,
    required this.choice,
    this.onPressed,
    this.dateTime,
  });

  final String headerImg;
  final String headerTxt;
  final String choice;
  final void Function()? onPressed;
  final DateTime? dateTime;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        ImageIcon(AssetImage(headerImg), color: context.colorScheme.primary),
        Text(
          headerTxt,
          style: context.textTheme.displayMedium!.copyWith(fontWeight: .w400),
        ),
        Expanded(child: SizedBox()),
        InkWell(
          onTap: onPressed,
          child: Text(
            dateTime == null ? choice : dateTime.toString(),
            style: context.textTheme.displaySmall!.copyWith(
              color: context.colorScheme.primary,
              decoration: .underline,
              decorationColor: context.colorScheme.primary,
              decorationThickness: 2,
            ),
          ),
        ),
      ],
    );
  }
}
