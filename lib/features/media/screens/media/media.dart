import 'package:ecommerce_admin_panel/common/widgets/layouts/templates/site_layout.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/responsive_screens/media_desktop.dart';
import 'package:flutter/material.dart';


class mediaScreen extends StatelessWidget {
  const mediaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return danSiteTemplate(
      desktop: mediaDesktopScreen(),
    );
  }
}
