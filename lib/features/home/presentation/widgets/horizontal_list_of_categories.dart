import 'package:evently_app/features/home/data/models/category_model.dart';
import 'package:evently_app/features/home/presentation/widgets/custom_category_item.dart';
import 'package:flutter/material.dart';

class HorizontalTabsListOfCategories extends StatefulWidget {
  const HorizontalTabsListOfCategories({
    super.key,
    required this._tabBarController,
    required this.curruntCategory,
    required this.categories,
    required this.isSelected,
  });

  final TabController _tabBarController;
  final int curruntCategory;
  final List<CategoryModel> categories;
  final int isSelected;

  @override
  State<HorizontalTabsListOfCategories> createState() =>
      _HorizontalTabsListOfCategoriesState();
}

class _HorizontalTabsListOfCategoriesState
    extends State<HorizontalTabsListOfCategories> {
  late int _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: .ltr,
      child: DefaultTabController(
        length: widget.categories.length,
        initialIndex: widget.curruntCategory,
        child: TabBar(
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          overlayColor: WidgetStatePropertyAll(Colors.transparent),
          isScrollable: true,
          tabAlignment: .start,
          labelPadding: EdgeInsets.zero,
          controller: widget._tabBarController,
          onTap: (value) {
            setState(() {
              _selectedCategory = value;
            });
          },
          tabs: List.generate(widget.categories.length, (index) {
            return CustomCategoryItem2(
              isSelected: _selectedCategory,
              index: index,
              categoryModel: widget.categories[index],
            );
          }),
        ),
      ),
    );
  }
}
