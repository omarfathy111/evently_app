import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_size_utils.dart';
import 'package:evently_app/model/category.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/screens/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventsSection extends StatelessWidget {
   EventsSection({super.key});

  List<Category> getListGetegories = Category.getAllGategories();

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
      var provider = Provider.of<HomeProvider>(context);

    return DefaultTabController(
      length: getListGetegories.length,
      child: TabBar(
        isScrollable: true,
        onTap: provider.changeTabIndex,
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        labelPadding: EdgeInsets.symmetric(
          horizontal: AppSizeUtils.getwidth(context) * 0.02,
        ),
        tabAlignment: TabAlignment.start,
        tabs: getListGetegories.map((category) {
          return CategoryItem(

            isSelected:
                provider.tabIndex == getListGetegories.indexOf(category),
            category: category,
          );
        }).toList(),
      ),
    );
  }
}
