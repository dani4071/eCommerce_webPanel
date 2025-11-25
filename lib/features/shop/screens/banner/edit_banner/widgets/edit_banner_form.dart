import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/banner/edit_banner_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../routes/app_screens.dart';


class editBannerForm extends StatelessWidget {
  const editBannerForm({super.key, required this.banner});


  final bannerModel banner;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(editBannerController());
    controller.init(banner);
    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm),
            Text(
              'Create New Banner',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: danSizes.spacebtwsections),

            // Image Uploader & Featured Checkbox
            Column(
              children: [
                Obx(
                      () => GestureDetector(
                    onTap: () => controller.pickImage(),
                    child: danRoundedImage(
                      width: 400,
                      height: 200,
                      backgroundColor: danColors.primaryBackground,
                      image: controller.imageURL.value.isNotEmpty
                          ? controller.imageURL.value
                          : danImage.t2AppLogo,
                      imageType: controller.imageURL.value.isNotEmpty
                          ? ImageType.network
                          : ImageType.asset,
                    ),
                  ),
                ),

                SizedBox(height: danSizes.spacebtwItems),
                TextButton(
                  onPressed: () => controller.pickImage(),
                  child: Text('Select Image'),
                ),
              ],
            ),

            SizedBox(height: danSizes.spacebtwInputFields),

            Text(
              'Make your Banner Active or InActive',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Obx(
                  () => CheckboxMenuButton(
                value: controller.isActive.value,
                onChanged: (value) =>
                controller.isActive.value = value ?? false,
                child: Text('Active'),
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields),

            // Dropdown Menu Screens
            Obx(() {
              return DropdownButton<String>(
                value: controller.targetScreen.value,
                onChanged: (String? newValue) =>
                controller.targetScreen.value = newValue!,
                items: appScreens.allAppScreenItems
                    .map<DropdownMenuItem<String>>((value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                })
                    .toList(),
              );
            }),

            SizedBox(height: danSizes.spacebtwInputFields * 2),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => controller.updateBanner(banner), child: Text('Update')),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2),
          ],
        ),
      ),
    );
  }
}
