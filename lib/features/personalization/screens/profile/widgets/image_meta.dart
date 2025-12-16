import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class imageAndMeta extends StatelessWidget {
  const imageAndMeta({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(userController());

    return danCircularContainer(
      padding: EdgeInsets.symmetric(vertical: danSizes.lg, horizontal: danSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              // user image
              Obx(
                () => danImageUploader(
                  right: 10,
                  bottom: 20,
                  left: null,
                  width: 200,
                  height: 200,
                  circular: true,
                  icon: Iconsax.camera,
                  loading: controller.loading.value,
                  onIconButtonPressed: () => controller.updateProfilePicture(),
                  imageType: controller.user.value.profilePicture.isNotEmpty ? ImageType.network : ImageType.asset,
                  image: controller.user.value.profilePicture.isNotEmpty ? controller.user.value.profilePicture : danImage.t2AppLogo,
                ),
              ),
              SizedBox(height: danSizes.spacebtwItems,),
              Obx(()=> Text(controller.user.value.fullName, style: Theme.of(context).textTheme.headlineLarge,)),
              Obx(()=> Text(controller.user.value.email)),
              SizedBox(height: danSizes.spacebtwItems,),
            ],
          )
        ],
      ),
    );
  }
}
