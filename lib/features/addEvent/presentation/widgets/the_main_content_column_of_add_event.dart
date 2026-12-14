import 'package:evently_app/core/services/firebase_firestore_service.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/shared/snack_bar_widget.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../../shared/custom_text_field.dart';
import '../../data/models/event_model.dart';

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
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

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
                  var pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (pickedTime != null) {
                    timeOfDay = pickedTime;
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
            widget: isLoading
                ? CircularProgressIndicator(color: context.colorScheme.scrim)
                : Text(context.appLocalizations!.add_event),
          ),
          Gap(16),
        ],
      ),
    );
  }

  Future<void> addEvent() async {
    if (isLoading) return;

    final title = titleCtrl.text.trim();
    final desc = descCtrl.text.trim();
    if (title.isEmpty ||
        desc.isEmpty ||
        selectedDateTime == null ||
        timeOfDay == null) {
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .error,
        massage: 'Please fill in title, description, date, and time',
      );
      return;
    }

    final selectedCategory = widget.categories[widget.isSelected];
    final eventImg = context.appThemeProvider.themeMode.isDark
        ? (selectedCategory.categoryBGImgDark ?? '')
        : (selectedCategory.categoryBGImgLight ?? '');

    final event = EventModel(
      eventId: '',
      eventTitle: title,
      eventDesc: desc,
      eventImg: eventImg,
      eventDate: selectedDateTime!,
      eventTime: DateTime(
        selectedDateTime!.year,
        selectedDateTime!.month,
        selectedDateTime!.day,
        timeOfDay!.hour,
        timeOfDay!.minute,
      ),
      eventCategoryName: selectedCategory.categoryNameEN,
    );

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestoreSevice.addNewEvent(event);
      if (!mounted) return;
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .success,
        massage: 'Successfully Added',
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .error,
        massage: e.toString(),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}
