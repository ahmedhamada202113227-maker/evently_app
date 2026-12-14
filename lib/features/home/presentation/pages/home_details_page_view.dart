import 'package:evently_app/core/services/firebase_firestore_service.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/addEvent/data/models/event_model.dart';
import 'package:evently_app/features/home/presentation/widgets/home_details_page_view_body.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';

class HomeDetailsPageView extends StatelessWidget {
  const HomeDetailsPageView({super.key, this.eventModel});

  final EventModel? eventModel;

  @override
  Widget build(BuildContext context) {
    final EventModel? initialEvent =
        eventModel ?? (ModalRoute.of(context)?.settings.arguments as EventModel?);

    if (initialEvent == null) {
      return Directionality(
        textDirection: .ltr,
        child: Scaffold(
          appBar: _buildAppBar(context, currentEvent: null),
          body: const SafeArea(
            child: Center(child: Text('No event details available')),
          ),
        ),
      );
    }

    return StreamBuilder<EventModel?>(
      initialData: initialEvent,
      stream: FirebaseFirestoreSevice.getEventByIdStream(initialEvent.eventId),
      builder: (context, snapshot) {
        final EventModel currentEvent = snapshot.data ?? initialEvent;

        return Directionality(
          textDirection: .ltr,
          child: Scaffold(
            appBar: _buildAppBar(context, currentEvent: currentEvent),
            body: SafeArea(
              child: HomeDetailsPageViewBody(eventModel: currentEvent),
            ),
          ),
        );
      },
    );
  }

  AppBar _buildAppBar(
    BuildContext context, {
    required EventModel? currentEvent,
  }) {
    return AppBar(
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
          margin: const EdgeInsets.only(right: 2),
          decoration: BoxDecoration(
            color: context.colorScheme.surface,
            border: Border.all(color: context.colorScheme.onPrimary),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            hoverColor: Colors.transparent,
            onPressed: currentEvent == null
                ? null
                : () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.editEvent,
                      arguments: currentEvent,
                    );
                  },
            icon: ImageIcon(
              AssetImage(Assets.assetsImagesSharedIconsEditEvent),
              color: context.colorScheme.primary,
              size: 34,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 12),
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
    );
  }
}
