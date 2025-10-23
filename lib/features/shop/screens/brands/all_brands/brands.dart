import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/responsive_screens/brands_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/responsive_screens/brands_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/all_brands/responsive_screens/brands_tablet.dart';
import 'package:flutter/material.dart';

class brandsScreen extends StatelessWidget {
  const brandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: brandDesktopScreen(),
      tablet: brandTabletScreen(),
      mobile: brandMobileScreen(),
    );
  }
}
