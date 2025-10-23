import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/create_banner/responsive_screens/create_banner_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_tablet.dart';
import 'package:flutter/material.dart';

class createBannerScreen extends StatelessWidget {
  const createBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: createBannerDesktopScreen(),
      tablet: createCategoryTabletScreen(),
      mobile: createCategoryMobileScreen(),
    );
  }
}
