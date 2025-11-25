import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/models/brand_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/category_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/edit_brand/responsive_screens/edit_brand_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/edit_brand/responsive_screens/edit_brand_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/edit_brand/responsive_screens/edit_brand_tablet.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/responsive_screens/edit_category_tablet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


class editBrandScreen extends StatelessWidget {
  const editBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final brand = Get.arguments;

    return danSiteTemplate(
      desktop: editBrandDesktopScreen(brand: brand),
      tablet: editBrandTabletScreen(brand: brand),
      mobile: editBrandMobileScreen(brand: brand),
    );
  }
}
