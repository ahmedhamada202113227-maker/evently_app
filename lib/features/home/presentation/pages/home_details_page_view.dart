import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/presentation/widgets/home_details_page_view_body.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';

class HomeDetailsPageView extends StatelessWidget {
  const HomeDetailsPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: .ltr,
      child: Scaffold(
        appBar: AppBar(
          forceMaterialTransparency: true,
          toolbarHeight: 45,
          leadingWidth: 70,
          automaticallyImplyLeading: false,
          leading: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Container(
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                border: Border.all(color: context.colorScheme.onPrimary),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                hoverColor: Colors.transparent,
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: ImageIcon(
                  AssetImage(Assets.assetsImagesSharedIconsArrowLeft),
                  color: context.colorScheme.scrim,
                  size: 34,
                ),
              ),
            ),
          ),
          title: Text(
            context.appLocalizations!.event_details,
            style: context.textTheme.displayLarge,
          ),
          centerTitle: true,
          actions: [
            Container(
              margin: EdgeInsets.only(right: 2),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                border: Border.all(color: context.colorScheme.onPrimary),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                hoverColor: Colors.transparent,

                onPressed: () {},
                icon: ImageIcon(
                  AssetImage(Assets.assetsImagesSharedIconsEditEvent),
                  color: context.colorScheme.primary,
                  size: 34,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                border: Border.all(color: context.colorScheme.onPrimary),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                hoverColor: Colors.transparent,

                onPressed: () {},
                icon: ImageIcon(
                  AssetImage(Assets.assetsImagesSharedIconsTrash),
                  color: context.colorScheme.error,
                  size: 34,
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(child: HomeDetailsPageViewBody()),
      ),
    );
  }
}
