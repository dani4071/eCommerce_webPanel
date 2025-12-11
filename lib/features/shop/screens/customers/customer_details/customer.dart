import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/responsive_screens/customer_detail_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/responsive_screens/customer_detail_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/responsive_screens/customer_detail_tablet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class customerDetailsScreen extends StatelessWidget {
  const customerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customer = Get.arguments;
    final customerId = Get.parameters['customersId'];

    return danSiteTemplate(
      desktop: customerDetailsDesktopScreen(customer: customer),
      tablet: customerDetailsTabletScreen(customer: customer),
      mobile: customerDetailsMobileScreen(customer: customer),
    );
  }
}
