import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/personalization/screens/settings/widgets/image_meta.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../widgets/form.dart';



class settingsDesktopScreen extends StatelessWidget {
  const settingsDesktopScreen({super.key});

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
              danBreadCrumbsWithHeading(heading: 'Settings', breadcrumbItems: ['Settings']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Body
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // profile pic and Meta
                  Expanded(child: imageAndMeta()),
                  SizedBox(width: danSizes.spacebtwsections,),

                  // Form
                  Expanded(flex: 2, child: settingsForm(),)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
