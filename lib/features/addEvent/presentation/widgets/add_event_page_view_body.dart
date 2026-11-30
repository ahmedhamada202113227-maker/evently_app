import 'package:evently_app/extensions/app_build_context_extension.dart';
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

  int curruntCategory = 0;

  int isSelected = 0;

  @override
  void initState() {
    _tabBarController = TabController(
      initialIndex: isSelected,
      length: categories.length,
      vsync: this,
    );
    super.initState();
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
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
                            context.appThemeProvider.themeMode == ThemeMode.dark
                                ? categories[index].categoryBGImgDark!
                                : categories[index].categoryBGImgLight!,
                          ),
                          fit: .scaleDown,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: HorizontalTabsListOfCategories(
                categories: categories,
                curruntCategory: curruntCategory,
                isSelected: isSelected,
                tabBarController: _tabBarController,
              ),
            ),
            SliverToBoxAdapter(
              child: Directionality(
                textDirection: .rtl,
                child: TheMainContentColumnOfAddEvent(
                 
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
