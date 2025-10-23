import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/create_brand/responsive_screens/create_brand_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/create_brand/responsive_screens/create_brand_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/create_brand/responsive_screens/create_brand_tablet.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_tablet.dart';
import 'package:flutter/material.dart';


class createBrandsScreen extends StatelessWidget {
  const createBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: createBrandDesktopScreen(),
      tablet: createBrandTabletScreen(),
      mobile: createBrandMobileScreen(),
    );
  }
}
