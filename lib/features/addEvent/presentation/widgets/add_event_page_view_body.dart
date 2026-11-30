import 'package:evently_app/extensions/app_build_context_extension.dart';
import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/extensions/app_radius.dart';
import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/features/home/presentation/widgets/horizontal_list_of_categories.dart';
import 'package:flutter/material.dart';

import 'the_main_content_column_of_add_event.dart';

class AddEventPageViewBody extends StatefulWidget {
  const AddEventPageViewBody({super.key});

  @override
  State<AddEventPageViewBody> createState() => _AddEventPageViewBodyState();
}

class _AddEventPageViewBodyState extends State<AddEventPageViewBody>
    with SingleTickerProviderStateMixin {
  List<CategoryModel> categories = CategoryModel.getCategoriesList();

  late TabController _tabBarController;

  int _lastSelectedIndex = 0;

  int get _selectedCategoryIndex => _tabBarController.index;

  @override
  void initState() {
    _tabBarController = TabController(
      initialIndex: _lastSelectedIndex,
      length: categories.length,
      vsync: this,
    );
    _tabBarController.addListener(_updateSelectedIndex);

    super.initState();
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
    _tabBarController.dispose();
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
              margin: EdgeInsets.symmetric(vertical: 16),
              width: .infinity,
              height: context.height * 0.3,
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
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
              textDirection: .rtl,
              child: TheMainContentColumnOfAddEvent(
                categories: categories,
                isSelected: _selectedCategoryIndex,
              ),
            ),
          ),
        ],
      ).horizontalPadding(12),
    );
  }
}
