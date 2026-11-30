import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/features/home/presentation/widgets/custom_category_item.dart';
import 'package:flutter/material.dart';

class HorizontalTabsListOfCategories extends StatefulWidget {
  const HorizontalTabsListOfCategories({
    super.key,
    required this.tabBarController,
    required this.selectedCat,
    required this.categories,
    required this.isSelected,
  });

  final TabController tabBarController;
  final int selectedCat;
  final List<CategoryModel> categories;
  final int isSelected;

  @override
  State<HorizontalTabsListOfCategories> createState() =>
      _HorizontalTabsListOfCategoriesState();
}

class _HorizontalTabsListOfCategoriesState
    extends State<HorizontalTabsListOfCategories> {
  late int selectedCategory;

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.selectedCat;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: .ltr,
      child: DefaultTabController(
        length: widget.categories.length,
        initialIndex: selectedCategory,
        child: TabBar(
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
          isScrollable: true,
          tabAlignment: .start,
          labelPadding: EdgeInsets.zero,
          controller: widget.tabBarController,
          onTap: (value) {
            setState(() {
              selectedCategory = value;
              debugPrint(
                '// --------------------------- ${selectedCategory.toString()}',
              );
            });
          },
          tabs: List.generate(widget.categories.length, (index) {
            return CustomCategoryItem(
              isSelected: selectedCategory,
              index: index,
              categoryModel: widget.categories[index],
            );
          }),
        ),
      ),
    );
  }
}
