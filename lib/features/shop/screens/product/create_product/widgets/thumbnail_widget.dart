import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_image_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class productThumbnailImage extends StatelessWidget {
  const productThumbnailImage({super.key});

  @override
  Widget build(BuildContext context) {

    final productImageController controller = Get.put(productImageController());

    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Thumbnail Text
          Text('Product Thumbnail', style: Theme.of(context).textTheme.headlineSmall,),
          SizedBox(height: danSizes.spacebtwItems,),

          // Container for product thumbnail
          danCircularContainer(
            height: 300,
            backgroundColor: danColors.primaryBackground,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Thumbnail image
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Obx(
                          () => danRoundedImage(
                            width: 220,
                            height: 220,
                            image: controller.selectedThumbnailImageUrl.value ?? danImage.t2AppLogo,
                            imageType: controller.selectedThumbnailImageUrl.value == null ? ImageType.asset : ImageType.network,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Add Thumbnail buuton
                  SizedBox(
                    width: 200,
                    child: OutlinedButton(
                        onPressed: () => controller.selectThumbnailImage(),
                        child: Text('Add Thumbnail'),
                    ),)
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
