import 'package:ecommerce_admin_panel/common/widgets/responsive/responsive_design.dart';
import 'package:ecommerce_admin_panel/common/widgets/responsive/screens/desktop_layout.dart';
import 'package:ecommerce_admin_panel/common/widgets/responsive/screens/mobile_layout.dart';
import 'package:ecommerce_admin_panel/common/widgets/responsive/screens/tablet_layout.dart';
import 'package:flutter/material.dart';

class danSiteTemplate extends StatelessWidget {
  // line 22 & 21 is just so if tablet and mobile is not available we just use desktop

  final Widget? desktop;

  final Widget? tablet;

  final Widget? mobile;

  final bool useLayout;

  const danSiteTemplate({
    super.key,
    this.desktop,
    this.tablet,
    this.mobile,
    this.useLayout = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: danResponsiveWidget(
        desktop: useLayout ? desktopLayout(body: desktop) : desktop ?? Container(),
        tablet: useLayout ? tabletLayout(body: tablet ?? desktop) : tablet ?? desktop ?? Container(),
        mobile: useLayout ? mobileLayout(body: mobile ?? desktop) : mobile ?? desktop ?? Container(),
      ),
    );
  }
}
