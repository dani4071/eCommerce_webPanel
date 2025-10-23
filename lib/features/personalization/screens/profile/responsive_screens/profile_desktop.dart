import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../widgets/form.dart';
import '../widgets/image_meta.dart';

class profileDesktopScreen extends StatelessWidget {
  const profileDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(heading: 'Profile', breadcrumbItems: ['Profile']),
              SizedBox(height: danSizes.spacebtwsections,),

              // Body
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // profile Pic and Meta
                  Expanded(child: imageAndMeta()),
                  SizedBox(width: danSizes.spacebtwsections,),

                  // Form
                  Expanded(flex: 2, child: profileForm(),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
