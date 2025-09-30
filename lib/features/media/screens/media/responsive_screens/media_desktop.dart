import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/media_content.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/media_uploader.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../controllers/media_controller.dart';

class mediaDesktopScreen extends StatelessWidget {
  const mediaDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(mediaController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // Bread crumbs
                  danBreadCrumbsWithHeading(heading: 'Media', breadcrumbItems: [danRoutes.login, 'Media Screen'],),


                  // Toggle image section button
                  SizedBox(
                    width: danSizes.buttonwidth * 1.5,
                    child: ElevatedButton.icon(
                      onPressed: () => controller.showImagesUploaderSection.value = !controller.showImagesUploaderSection.value,
                      icon: Icon(Iconsax.cloud_add),
                      label: Text('Upload Images'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: danSizes.spacebtwsections,),

              // upload area
              mediaUploader(),


              // media
              mediaContent(allowSelection: false, allowMultipleSelection: false,),



            ],
          ),
        ),
      ),
    );
  }
}
