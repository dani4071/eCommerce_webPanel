import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/animation_loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/features/media/screens/media/widgets/view_image_details.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/images/danRounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../controllers/media_controller.dart';
import 'folder_dropdown.dart';

class mediaContent extends StatelessWidget {
  const mediaContent({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = mediaController.instance;
    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Media image header
          // Folders dropdown
          Row(
            children: [
              Text(
                'Select Folder',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(width: danSizes.spacebtwItems),
              mediaFolderDropDown(
                onChanged: (MediaCategory? newValue) {
                  if (newValue != null) {
                    controller.selectedPath.value = newValue;
                    controller.getMediaImages();
                  }
                },
              ),
            ],
          ),

          // Media images Header
          SizedBox(height: danSizes.spacebtwsections),

          Obx(() {

            // Get selected folder images
            List<ImageModel> images = _getSelectedFolderImages(controller);

            // loader
            if(controller.loading.value && images.isEmpty) return const danLoaderAnimation();


            // empty widget
            if (images.isEmpty) return _buildEmptyAnimationWidget(context);

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.start,
                  spacing: danSizes.spacebtwItems / 2,
                  runSpacing: danSizes.spacebtwItems / 2,
                  children: images.map((image) => GestureDetector(
                    onTap: () => Get.dialog(imagePopUp(image: image)),
                    child: SizedBox(
                      width: 140,
                      height: 180,
                      child: Column(
                        children: [
                          _buildSimpleList(image),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: danSizes.sm,
                              ),
                              child: Text(
                                image.filename,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )).toList(),
                ),

                // load more media button
                if (!controller.loading.value)
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: danSizes.spacebtwItems,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: danSizes.buttonwidth,
                        child: ElevatedButton.icon(
                          onPressed: () => controller.loadMoreMediaImages(),
                          label: Text('Load More'),
                          icon: Icon(Iconsax.arrow_down),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }



  List<ImageModel> _getSelectedFolderImages(mediaController controller)
  {
    List<ImageModel> images = [];

    if(controller.selectedPath.value == MediaCategory.banners) {
      images = controller.allBannerImages.where((image) => image.url.isNotEmpty).toList();
    } else if (controller.selectedPath.value == MediaCategory.brands) {
      images = controller.allBrandImages.where((image) => image.url.isNotEmpty).toList();
    } else if (controller.selectedPath.value == MediaCategory.categories) {
      images = controller.allCategoryImages.where((image) => image.url.isNotEmpty).toList();
    } else if (controller.selectedPath.value == MediaCategory.products) {
      images = controller.allProductImages.where((image) => image.url.isNotEmpty).toList();
    } else if (controller.selectedPath.value == MediaCategory.users) {
      images = controller.allUserImages.where((image) => image.url.isNotEmpty).toList();
    }
    return images;
  }

  Widget _buildEmptyAnimationWidget(BuildContext context)
  {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: danSizes.lg * 3),
      child: danAnimationLoaderWidget(
        height: 300,
        width: 300,
        text: 'Select your desired folder',
        animation: danImage.loadingAnimation,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }


  Widget _buildSimpleList(ImageModel image) {
    return danRoundedImage(
      width: 140,
      height: 140,
      padding: danSizes.sm,
      image: image.url,
      imageType: ImageType.network,
      margin: danSizes.spacebtwItems / 2,
      backgroundColor: danColors.primaryBackground,
    );
  }
}
