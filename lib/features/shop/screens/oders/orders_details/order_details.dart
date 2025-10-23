import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/orders_details/responsive_screens/order_details_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/orders_details/responsive_screens/order_details_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/oders/orders_details/responsive_screens/order_details_tablet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class orderDetailsScreen extends StatelessWidget {
  const orderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = Get.arguments;
    return danSiteTemplate(
      desktop: orderDetailsDesktopScreen(order: order),
      tablet: orderDetailsTabletScreen(order: order),
      mobile: orderDetailsMobileScreen(order: order),
    );
  }
}
