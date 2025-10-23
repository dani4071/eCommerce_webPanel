import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/profile/responsive_screens/profile_desktop.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/profile/responsive_screens/profile_mobile.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/profile/responsive_screens/profile_tablet.dart';
import 'package:flutter/material.dart';

class profileScreen extends StatelessWidget {
  const profileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: profileDesktopScreen(),
      tablet: profileTabletScreen(),
      mobile: profileMobileScreen(),
    );
  }
}
