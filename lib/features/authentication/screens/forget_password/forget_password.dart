import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/forget_password/responsive_screens/forget_password_desktop_tablet.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/forget_password/responsive_screens/forget_password_mobile.dart';
import 'package:flutter/material.dart';

class forgetPasswordScreen extends StatelessWidget {
  const forgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      useLayout: false,
      desktop: forgetPasswordScreenDesktopTablet(),
      mobile: forgetPasswordScreenMobile(),
    );
  }
}
