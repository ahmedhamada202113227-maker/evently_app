import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/addEvent/presentation/widgets/add_event_page_view_body.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';

class AddEventPageView extends StatelessWidget {
  const new({super.key});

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
            context.appLocalizations!.add_event,
            style: context.textTheme.displayLarge,
          ),
          centerTitle: true,
        ),
        body: SafeArea(child: AddEventPageViewBody()),
      ),
    );
  }
}
