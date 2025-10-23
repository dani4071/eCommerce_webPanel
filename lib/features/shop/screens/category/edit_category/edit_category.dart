import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_tablet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class editCategoryScreen extends StatelessWidget {
  const editCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final category = Get.arguments;
    // final category = categoryModel(id: '', name: '', image: '');

    return danSiteTemplate(
      desktop: editCategoryDesktopScreen(category: category),
      tablet: editCategoryTabletScreen(category: category),
      mobile: editCategoryMobileScreen(category: category),
    );
  }
}
