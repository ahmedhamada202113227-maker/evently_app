import 'package:evently_app/core/services/firebase_firestore_service.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/extensions/app_radius.dart';
import 'package:evently_app/features/addEvent/data/models/event_model.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/features/home/presentation/widgets/horizontal_list_of_categories.dart';
import 'package:evently_app/shared/custom_text_button.dart';
import 'package:evently_app/shared/custom_text_field.dart';
import 'package:evently_app/shared/snack_bar_widget.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class EditEventPageViewBody extends StatefulWidget {
  const EditEventPageViewBody({super.key, required this.eventModel});

  final EventModel eventModel;

  @override
  State<EditEventPageViewBody> createState() => _EditEventPageViewBodyState();
}

class _EditEventPageViewBodyState extends State<EditEventPageViewBody>
    with SingleTickerProviderStateMixin {
  final List<CategoryModel> categories = CategoryModel.getCategoriesList();

  late TabController _tabBarController;
  late int _lastSelectedIndex;

  late final TextEditingController titleCtrl;
  late final TextEditingController descCtrl;
  late DateTime selectedDateTime;
  late TimeOfDay timeOfDay;

  bool isLoading = false;

  int get _selectedCategoryIndex => _tabBarController.index;

  @override
  void initState() {
    super.initState();
    final initialIndex = categories.indexWhere(
      (cat) =>
          cat.categoryNameEN.toLowerCase() ==
          widget.eventModel.eventCategoryName.toLowerCase(),
    );
    _lastSelectedIndex = initialIndex >= 0 ? initialIndex : 0;

    _tabBarController = TabController(
      initialIndex: _lastSelectedIndex,
      length: categories.length,
      vsync: this,
    );
    _tabBarController.addListener(_updateSelectedIndex);

    titleCtrl = TextEditingController(text: widget.eventModel.eventTitle);
    descCtrl = TextEditingController(text: widget.eventModel.eventDesc);
    selectedDateTime = widget.eventModel.eventDate;
    timeOfDay = TimeOfDay.fromDateTime(widget.eventModel.eventTime);
  }

  void _updateSelectedIndex() {
    final selectedIndex = _tabBarController.index;
    if (_lastSelectedIndex != selectedIndex) {
      _lastSelectedIndex = selectedIndex;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabBarController.removeListener(_updateSelectedIndex);
    _tabBarController.dispose();
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: context.scrollConfigurationBehavior.copyWith(scrollbars: false),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              width: .infinity,
              height: context.height * 0.3,
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabBarController,
                children: List.generate(
                  categories.length,
                  (index) => Container(
                    width: context.width,
                    height: context.height * 0.3,
                    decoration: BoxDecoration(
                      color: context.colorScheme.surface,
                      image: DecorationImage(
                        image: AssetImage(
                          context.appThemeProvider.themeMode.isDark
                              ? categories[index].categoryBGImgDark!
                              : categories[index].categoryBGImgLight!,
                        ),
                        fit: .scaleDown,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ).circularRadius(16),
                ),
              ),
            ).circularRadius(16),
          ),
          SliverToBoxAdapter(
            child: HorizontalTabsListOfCategories(
              categories: categories,
              selectedCat: _selectedCategoryIndex,
              isSelected: _selectedCategoryIndex,
              tabBarController: _tabBarController,
            ),
          ),
          SliverToBoxAdapter(
            child: Directionality(
              textDirection:
                  context.appLocalizationProvider.defultAppLaguage == 'en'
                  ? .ltr
                  : .rtl,
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  const Gap(20),
                  Row(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        context.appLocalizations!.title,
                        style: context.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  const Gap(10),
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
                  const Gap(16),
                  Row(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        context.appLocalizations!.description,
                        style: context.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                  const Gap(8),
                  CustomTextField(
                    hintTxt: context.appLocalizations!.event_description_hint,
                    maxLines: 6,
                    hintStyle: context.textTheme.displaySmall!.copyWith(
                      color: context.colorScheme.onError,
                    ),
                    controller: descCtrl,
                  ),
                  const Gap(16),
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
                      const Expanded(child: SizedBox()),
                      InkWell(
                        onTap: () async {
                          final now = DateTime.now();
                          final today = DateTime(now.year, now.month, now.day);
                          final firstDate = selectedDateTime.isBefore(today)
                              ? selectedDateTime
                              : today;
                          final lastDate = now.add(const Duration(days: 365));

                          final dateTime = await showDatePicker(
                            locale: Locale(
                              context.appLocalizationProvider.defultAppLaguage,
                            ),
                            context: context,
                            initialDate: selectedDateTime.isAfter(lastDate)
                                ? lastDate
                                : selectedDateTime,
                            firstDate: firstDate,
                            lastDate: lastDate,
                          );
                          if (dateTime != null) {
                            setState(() {
                              selectedDateTime = dateTime;
                            });
                          }
                        },
                        child: Text(
                          DateFormat.yMMMd(
                            context.appLocalizationProvider.defultAppLaguage,
                          ).format(selectedDateTime),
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
                  const Gap(16),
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
                      const Expanded(child: SizedBox()),
                      InkWell(
                        onTap: () async {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: timeOfDay,
                          );
                          if (pickedTime != null) {
                            setState(() {
                              timeOfDay = pickedTime;
                            });
                          }
                        },
                        child: Text(
                          timeOfDay.format(context),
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
                  const Gap(20),
                  CustomButton(
                    onPressed: updateEvent,
                    widget: isLoading
                        ? CircularProgressIndicator(
                            color: context.colorScheme.scrim,
                          )
                        : Text(context.appLocalizations!.update_event),
                  ),
                  const Gap(16),
                ],
              ),
            ),
          ),
        ],
      ).horizontalPadding(12),
    );
  }

  Future<void> updateEvent() async {
    if (isLoading) return;

    final title = titleCtrl.text.trim();
    final desc = descCtrl.text.trim();
    if (title.isEmpty || desc.isEmpty) {
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .error,
        massage: 'Please fill in title and description',
      );
      return;
    }

    final selectedCategory = categories[_selectedCategoryIndex];
    final eventImg = context.appThemeProvider.themeMode.isDark
        ? (selectedCategory.categoryBGImgDark ?? '')
        : (selectedCategory.categoryBGImgLight ?? '');

    final updatedEvent = widget.eventModel.copyWith(
      eventTitle: title,
      eventDesc: desc,
      eventImg: eventImg,
      eventDate: selectedDateTime,
      eventTime: DateTime(
        selectedDateTime.year,
        selectedDateTime.month,
        selectedDateTime.day,
        timeOfDay.hour,
        timeOfDay.minute,
      ),
      eventCategoryName: selectedCategory.categoryNameEN,
    );

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestoreSevice.updateEvent(updatedEvent);
      if (!mounted) return;
      SnackBarWidget.show(
        context: context,
        animatedSnackBarType: .success,
        massage: 'Successfully Updated',
      );
      Navigator.pop(context, updatedEvent);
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
