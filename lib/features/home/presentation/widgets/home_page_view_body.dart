import 'package:evently_app/core/services/firebase_firestore_service.dart';
import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/features/addEvent/data/models/event_model.dart';
import 'package:evently_app/features/home/presentation/widgets/custom_category_item.dart';
import 'package:evently_app/features/home/presentation/widgets/one_card_item_of_vertical_events.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../data/models/category_model.dart';
import 'custom_header_app_bar_of_home_page_view.dart';

class HomePageViewBody extends StatefulWidget {
  const HomePageViewBody({super.key});

  @override
  State<HomePageViewBody> createState() => _HomePageViewBodyState();
}

class _HomePageViewBodyState extends State<HomePageViewBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabBarController;
  int isSelected = 0;

  List<CategoryModel> categoriesList = CategoryModel.getAllCategoriesList();

  @override
  void initState() {
    super.initState();
    _tabBarController = TabController(
      initialIndex: isSelected,
      length: categoriesList.length,
      vsync: this,
    );
    _tabBarController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (isSelected != _tabBarController.index) {
      setState(() {
        isSelected = _tabBarController.index;
      });
    }
  }

  @override
  void dispose() {
    _tabBarController.removeListener(_onTabChanged);
    _tabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: .ltr,
      child: Column(
        children: [
          CustomHeaderAppBarOfHomePageView(),
          Gap(25),
          TabBar(
            controller: _tabBarController,
            dividerColor: Colors.transparent,
            indicatorColor: Colors.transparent,
            overlayColor: WidgetStatePropertyAll(Colors.transparent),
            isScrollable: true,
            tabAlignment: .start,
            labelPadding: EdgeInsets.zero,
            onTap: (value) {
              setState(() {
                isSelected = value;
              });
            },
            tabs: List.generate(categoriesList.length, (index) {
              return CustomCategoryItem(
                isSelected: isSelected,
                index: index,
                categoryModel: categoriesList[index],
              );
            }),
          ),
          Gap(15),
          Expanded(
            child: TabBarView(
              controller: _tabBarController,
              children: categoriesList.map((category) {
                return Directionality(
                  textDirection:
                      context.appLocalizationProvider.defultAppLaguage == 'en'
                      ? .ltr
                      : .rtl,
                  child: _buildEventsList(category),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    ).horizontalPadding(12).verticalPadding(8);
  }

  Widget _buildEventsList(CategoryModel category) {
    return StreamBuilder<List<EventModel>>(
      stream: getEvents(
        categoryName: category.categoryNameEN == 'All'
            ? null
            : category.categoryNameEN,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error loading events',
              style: context.textTheme.displayMedium,
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final events = snapshot.data ?? [];
        if (events.isEmpty) {
          return Center(
            child: Text(
              'No events found',
              style: context.textTheme.displayMedium,
            ),
          );
        }

        return ListView.separated(
          itemCount: events.length,
          separatorBuilder: (context, index) => const Gap(12),
          itemBuilder: (context, index) {
            return OneCardItemOfVerticalEvents(eventModel: events[index]);
          },
        );
      },
    );
  }

  Stream<List<EventModel>> getEvents({String? categoryName}) {
    return FirebaseFirestoreSevice.getEventsStream(categoryName: categoryName);
  }
}
