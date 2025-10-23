import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/settings/responsive_screens/settings_desktop.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/settings/responsive_screens/settings_mobile.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/settings/responsive_screens/settings_tablet.dart';
import 'package:flutter/material.dart';

class settingsScreen extends StatelessWidget {
  const settingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: settingsDesktopScreen(),
      tablet: settingsTabletScreen(),
      mobile: settingsMobileScreen(),
    );
  }
}
