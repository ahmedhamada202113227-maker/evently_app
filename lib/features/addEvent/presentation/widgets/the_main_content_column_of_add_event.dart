import 'package:evently_app/core/services/firebase_firestore.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/shared/snack_bar_widget.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../../shared/custom_text_field.dart';

class TheMainContentColumnOfAddEvent extends StatefulWidget {
  const TheMainContentColumnOfAddEvent({
    super.key,
    required this.categories,
    required this.isSelected,
  });

  final List<CategoryModel> categories;
  final int isSelected;

  @override
  State<TheMainContentColumnOfAddEvent> createState() =>
      _TheMainContentColumnOfAddEventState();
}

class _TheMainContentColumnOfAddEventState
    extends State<TheMainContentColumnOfAddEvent> {
  DateTime? selectedDateTime;
  TimeOfDay? timeOfDay;

  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.appLocalizationProvider.defultAppLaguage == 'en'
          ? .ltr
          : .rtl,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Gap(20),
          Row(
            crossAxisAlignment: .start,
            children: [
              Text(
                context.appLocalizations!.title,
                style: context.textTheme.headlineSmall,
              ),
            ],
          ),
          Gap(10),
          CustomTextField(
            hintTxt: context.appLocalizations!.title,
            hintStyle: context.textTheme.displaySmall!.copyWith(
              color: context.colorScheme.onError,
            ),
            cursorColor: context.appThemeProvider.themeMode.isDark
                ? context.colorScheme.scrim
                : context.colorScheme.shadow,
                         controller: titleCtrl,
   
          ),
          Gap(16),
          Row(
            crossAxisAlignment: .start,
            children: [
              Text(
                context.appLocalizations!.description,
                style: context.textTheme.headlineSmall,
              ),
            ],
          ),
          Gap(8),
          CustomTextField(
            hintTxt: context.appLocalizations!.event_description_hint,
            maxLines: 6,
            hintStyle: context.textTheme.displaySmall!.copyWith(
              color: context.colorScheme.onError,
            ),
            controller: descCtrl,
          ),
          Gap(16),
          Row(
            spacing: 16,
            children: [
              ImageIcon(
                AssetImage(Assets.assetsImagesSharedIconsCalendarAdd),
                color: context.colorScheme.primary,
              ),
              Text(
                context.appLocalizations!.event_date,
                style: context.textTheme.displayMedium!.copyWith(
                  fontWeight: .w400,
                ),
              ),
              Expanded(child: SizedBox()),
              InkWell(
                onTap: () async {
                  var dateTime = await showDatePicker(
                    locale: Locale(
                      context.appLocalizationProvider.defultAppLaguage,
                    ),
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 40)),
                  );
                  if (dateTime != null) {
                    selectedDateTime = dateTime;
                    setState(() {});
                  }
                  return;
                },
                child: Text(
                  selectedDateTime == null
                      ? context.appLocalizations!.choose_date
                      : DateFormat.yMMMd(
                          context.appLocalizationProvider.defultAppLaguage,
                        ).format(selectedDateTime!),
                  style: context.textTheme.displaySmall!.copyWith(
                    color: context.colorScheme.primary,
                    decoration: .underline,
                    decorationColor: context.colorScheme.primary,
                    decorationThickness: 2,
                  ),
                ),
              ),
            ],
          ),

          Gap(16),
          Row(
            spacing: 16,
            children: [
              ImageIcon(
                AssetImage(Assets.assetsImagesSharedIconsClock),
                color: context.colorScheme.primary,
              ),
              Text(
                context.appLocalizations!.event_time,
                style: context.textTheme.displayMedium!.copyWith(
                  fontWeight: .w400,
                ),
              ),
              Expanded(child: SizedBox()),
              InkWell(
                onTap: () async {
                  var Time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (Time != null) {
                    timeOfDay = Time;
                    setState(() {});
                  }
                  return;
                },
                child: Text(
                  timeOfDay == null
                      ? context.appLocalizations!.choose_time
                      : timeOfDay!.format(context),
                  style: context.textTheme.displaySmall!.copyWith(
                    color: context.colorScheme.primary,
                    decoration: .underline,
                    decorationColor: context.colorScheme.primary,
                    decorationThickness: 2,
                  ),
                ),
              ),
            ],
          ),
          Gap(16),
          CustomButton(
            onPressed: addEvent,
            widget: isLoading == true
                ? CircularProgressIndicator(color: context.colorScheme.scrim)
                : Text(context.appLocalizations!.add_event),
          ),
          Gap(16),
        ],
      ),
    );
  }

  Future<void> addEvent() async {
    EventModel event = EventModel(
      eventId: '',
      eventTitle: titleCtrl.text,
      eventDesc: descCtrl.text,
      eventImg: widget.categories[widget.isSelected].categoryBGImgDark ?? '',
      eventDate: selectedDateTime!,
      eventTime: DateTime(
        selectedDateTime!.year,
        selectedDateTime!.month,
        selectedDateTime!.day,
        timeOfDay!.hour,
        timeOfDay!.minute,
      ),
      eventCategoryName: widget.categories[widget.isSelected].categoryNameEN,
    );
    try {
      isLoading = true;
      await FirebaseFirestoreSevice.addNewEvent(event);
      SnackBarWidget.show(
        // ignore: use_build_context_synchronously
        context: context,
        animatedSnackBarType: .success,
        massage: 'Successfully Added',
      );
      isLoading = false;
      setState(() {});
    } on Exception catch (e) {
      SnackBarWidget.show(
        // ignore: use_build_context_synchronously
        context: context,
        animatedSnackBarType: .success,
        massage: e.toString(),
      );
    } finally {
      isLoading == false;
    }
    setState(() {});
  }
}
