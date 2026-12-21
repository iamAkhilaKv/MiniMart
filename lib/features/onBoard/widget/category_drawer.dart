import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/app_colors.dart';

class CategoryDrawer extends HookConsumerWidget {
  final List<String> category;
  final ValueChanged<String?> onCategorySelected;

  const CategoryDrawer({super.key, required this.category, required this.onCategorySelected});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    return  ListView(
      padding: EdgeInsets.zero,
      children: [
        const DrawerHeader(
          decoration: BoxDecoration(color:AppColors.primary),
          child: Center(child: Text('Categories',style: TextStyle(color: AppColors.white),)),
        ),
        ListTile(
          title:  Text('All Products',style: TextStyle(color:AppColors.primary),),
          onTap: () {
            onCategorySelected(null);
            Navigator.pop(context);},
        ),

        ...category.map((categories)=>ListTile
          (
          title: Text(categories,style: TextStyle(color:AppColors.primary),),
          onTap: (){
                onCategorySelected(categories);
                Navigator.pop(context);
          },

        )),

      ],
    );
  }
}
