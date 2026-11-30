import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ResetPageViewBody extends StatelessWidget {
  const ResetPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(
            child: ImageIcon(AssetImage(Assets.assetsImagesAuthIconsReset)),
          ),
          Gap(15),
          CustomTextButton(txt: 'Reset password', onPressed: () {}),
          Gap(45),
        ],
      ),
    );
  }
}
