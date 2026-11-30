import 'package:evently_app/features/auth/reset/presentation/widgets/reset_page_view_body.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';

class ResetPageView extends StatelessWidget {
  const ResetPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          'Forget Password',
          style: TextStyle(color: Theme.of(context).colorScheme.tertiaryFixed),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: FittedBox(
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondaryContainer,
                border: Border.all(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
                borderRadius: BorderRadius.circular(25),
              ),

              child: FittedBox(
                fit: .scaleDown,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: ImageIcon(
                    AssetImage(Assets.assetsImagesSharedIconsArrowLeft),
                    color: Theme.of(context).colorScheme.primary,
                    size: 35,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(child: ResetPageViewBody()),
    );
  }
}
