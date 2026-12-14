import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/addEvent/data/models/event_model.dart';
import 'package:evently_app/features/editEvent/presentation/widgets/edit_event_page_view_body.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';

class EditEventPageView extends StatelessWidget {
  const EditEventPageView({super.key, this.eventModel});

  final EventModel? eventModel;

  @override
  Widget build(BuildContext context) {
    final EventModel? resolvedEvent =
        eventModel ?? (ModalRoute.of(context)?.settings.arguments as EventModel?);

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
            context.appLocalizations!.edit_event,
            style: context.textTheme.displayLarge,
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: resolvedEvent == null
              ? const Center(child: Text('No event selected'))
              : EditEventPageViewBody(eventModel: resolvedEvent),
        ),
      ),
    );
  }
}
