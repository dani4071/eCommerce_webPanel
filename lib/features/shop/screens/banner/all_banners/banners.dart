import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_tablet.dart';
import 'package:flutter/material.dart';

class bannersScreen extends StatelessWidget {
  const bannersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: bannersDesktopScreen(),
      tablet: bannersTabletScreen(),
      mobile: bannersMobileScreen(),
    );
  }
}
