import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/responsive_screens/create_category_tablet.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/create_product/responsive_screens/create_product_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/create_product/responsive_screens/create_product_mobile.dart' hide createProductDesktopScreen;
import 'package:ecommerce_admin_panel/features/shop/screens/product/create_product/responsive_screens/create_product_tablet.dart' hide createProductDesktopScreen;
import 'package:flutter/material.dart';


class createProductScreen extends StatelessWidget {
  const createProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: createProductDesktopScreen(),
      tablet: createProductTabletScreen(),
      mobile: createProductMobileScreen(),
    );
  }
}
