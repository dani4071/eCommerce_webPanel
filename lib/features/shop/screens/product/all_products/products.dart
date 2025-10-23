import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/all_banners/responsive_screens/banners_tablet.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/responsive_screens/products_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/responsive_screens/products_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/responsive_screens/products_tablet.dart';
import 'package:flutter/material.dart';

class productsScreen extends StatelessWidget {
  const productsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: productsDesktopScreen(),
      tablet: productsTabletScreen(),
      mobile: productsMobileScreen(),
    );
  }
}
