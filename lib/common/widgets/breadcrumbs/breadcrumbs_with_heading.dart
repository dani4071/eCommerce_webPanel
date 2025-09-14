import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart';
import 'package:iconsax/iconsax.dart';

import '../heading/page_heading.dart';

class danBreadCrumbsWithHeading extends StatelessWidget {
  const danBreadCrumbsWithHeading({
    super.key,
    required this.heading,
    required this.breadcrumbItems,
    this.returnToPreviousScreen = false,
  });

  // the heading for the page
  final String heading;


  // list of breadcrumbs items representing the navigation path
  final List<String> breadcrumbItems;


  // flag indicating whether to include a button to return to the previous screen
  final bool returnToPreviousScreen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Breadcrumb trail
        Row(
          children: [
            // dashboard link

            InkWell(
              onTap: () => Get.offAllNamed(danRoutes.dashboard),
              child: Padding(
                padding: const EdgeInsets.all(danSizes.xs),
                child: Text('Dashboard', style: Theme.of(context).textTheme.bodySmall!.apply(fontWeightDelta: -1),),
              ),
            ),

            for (int i = 0; i < breadcrumbItems.length; i++)
              Row(
                children: [
                  Text('/'),
                  InkWell(
                    onTap: i == breadcrumbItems.length - 1 ? null : () => Get.toNamed(breadcrumbItems[i]),
                    child: Padding(
                      padding: const EdgeInsets.all(danSizes.xs),

                      // format breadcrumb item: capitalize and remove leading '/'
                      child: Text(i == breadcrumbItems.length - 1 ? breadcrumbItems[i].capitalize.toString() : capitalize(breadcrumbItems[i].substring(1)), style: Theme.of(context).textTheme.bodySmall!.apply(fontWeightDelta: -1),),
                    ),
                  ),
                ],
              )
          ],
        ),
        
        SizedBox(height: danSizes.sm,),

        // heading of the page
        Row(
          children: [
            if (returnToPreviousScreen) IconButton(onPressed: ()=> Get.back(), icon: Icon(Iconsax.arrow_left)),
            if (returnToPreviousScreen) SizedBox(width: danSizes.spacebtwItems,),
            danPageHeading(heading: heading),
          ],
        )
      ],
    );
  }


  // function to capitalize the first letter of a string
  String capitalize(String s) {
    return s.isEmpty ? '' : s[0].toUpperCase() + s.substring(1);
  }
}
