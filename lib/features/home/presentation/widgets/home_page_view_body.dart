import 'package:evently_app/extensions/app_padding.dart';
import 'package:evently_app/features/home/presentation/widgets/custom_category_item.dart';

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
  List<Widget> get buildTabPages => CategoryModel.buildTabPages(context);

  @override
  void initState() {
    _tabBarController = TabController(
      initialIndex: isSelected,
      length: 4,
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
    return Directionality(
      textDirection: .ltr,
      child: DefaultTabController(
        initialIndex: isSelected,
        length: categoriesList.length,
        child: Column(
          children: [
            CustomHeaderAppBarOfHomePageView(),
            Gap(25),
            TabBar(
              dividerColor: Colors.transparent,
              indicatorColor: Colors.transparent,
              overlayColor: WidgetStatePropertyAll(Colors.transparent),
              isScrollable: true,
              tabAlignment: .start,
              labelPadding: EdgeInsets.zero,
              onTap: (value) {
                isSelected = value;
                setState(() {});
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
                children: [
                  Directionality(
                    textDirection: .rtl,
                    child: ListView.separated(
                      addAutomaticKeepAlives: false,
                      itemCount: buildTabPages.length,
                      separatorBuilder: (context, index) => Gap(8),
                      itemBuilder: (context, index) => buildTabPages[index],
                    ),
                  ),
                  Text('List2'),
                  Text('List3'),
                  Text('List4'),
                ],
              ),
            ),
          ],
        ),
      ),
    ).horizontalPadding(12).verticalPadding(8);
  }
}
