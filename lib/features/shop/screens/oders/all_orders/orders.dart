import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/all_orders/responsive_screens/orders_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/all_orders/responsive_screens/orders_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/all_orders/responsive_screens/orders_tablet.dart';
import 'package:flutter/material.dart';

class orderScreens extends StatelessWidget {
  const orderScreens({super.key});

  @override
  Widget build(BuildContext context) {
    //// video 51 everything about order
    //// couldnt add the address in order cause my database had no collection of address on the user collection so i wrote the code but skipped testing.
    return danSiteTemplate(
      desktop: ordersDesktopScreen(),
      tablet: ordersTabletScreen(),
      mobile: ordersMobileScreen(),
    );
  }
}
