import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:flutter/material.dart';

class RowComponentBlock extends StatelessWidget {
  const RowComponentBlock({
    super.key,
    required this.headTitle,
    required this.widget1,
    required this.widget2,
  });

  final String headTitle;
  final Widget widget1;
  final Widget widget2;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          headTitle,
          style: context.textTheme.displayLarge!.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
        Row(spacing: 8, children: [widget1, widget2]),
      ],
    );
  }
}
