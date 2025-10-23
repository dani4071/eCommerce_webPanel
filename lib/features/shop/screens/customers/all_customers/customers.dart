import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/all_customers/responsive_screens/customers_desktop.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/all_customers/responsive_screens/customers_mobile.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/all_customers/responsive_screens/customers_tablet.dart';
import 'package:flutter/material.dart';


class customersScreen extends StatelessWidget {
  const customersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: customersDesktopScreen(),
      tablet: customersTabletScreen(),
      mobile: customersMobileScreen(),
    );
  }
}
