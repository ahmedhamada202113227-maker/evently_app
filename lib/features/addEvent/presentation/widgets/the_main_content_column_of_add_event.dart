import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import '../../../../shared/custom_text_field.dart';
import 'cuustom_row_of_choose_time_and_date.dart';

class TheMainContentColumnOfAddEvent extends StatefulWidget {
  const TheMainContentColumnOfAddEvent({super.key});

  @override
  State<TheMainContentColumnOfAddEvent> createState() =>
      _TheMainContentColumnOfAddEventState();
}

class _TheMainContentColumnOfAddEventState
    extends State<TheMainContentColumnOfAddEvent> {
  // EventModel? eventModel;
  DateTime? selectedDateTime;

  TimeOfDay? timeOfDay;

  final TextEditingController titleCtrl = TextEditingController();

  final TextEditingController descCtrl = TextEditingController();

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
          // CustomRowOfChooseTimeAndDate(
          //   headerImg: Assets.assetsImagesSharedIconsCalendarAdd,
          //   headerTxt: context.appLocalizations!.event_date,
          //   choice: context.appLocalizations!.choose_date,
          //
          //   onPressed: () => showDatePicker(
          //     context: context,
          //     firstDate: DateTime.now(),
          //     lastDate: DateTime.now().add(const Duration(days: 40)),
          //   ),
          // ),
          Gap(16),
          CustomRowOfChooseTimeAndDate(
            headerImg: Assets.assetsImagesSharedIconsClock,
            headerTxt: context.appLocalizations!.event_time,
            choice: context.appLocalizations!.choose_time,
          ),
          Gap(16),
          CustomTextButton(
            onPressed: () {
              // Todo :

              // FirebaseFirestoreSevice.addNewEvent(eventModel!);
            },
            txt: context.appLocalizations!.add_event,
          ),
          Gap(16),
        ],
      ),
    );
  }
}
