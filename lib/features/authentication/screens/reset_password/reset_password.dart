import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/reset_password/responsive_screens/reset_password_desktop_tablet.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/reset_password/responsive_screens/reset_password_mobile.dart';
import 'package:flutter/material.dart';

class resetPasswordScreen extends StatelessWidget {
  const resetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      useLayout: false,
      desktop: resetPasswordScreenDesktopTablet(),
      mobile: resetPasswordScreenMobile(),
    );
  }
}
