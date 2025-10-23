import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/animation_loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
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

  mediaContent({
    super.key,
    required this.allowSelection,
    required this.allowMultipleSelection,
    this.alreadySelectedUrls,
    this.onImageSelected,

  });


  final bool allowSelection;
  final bool allowMultipleSelection;
  final List<String>? alreadySelectedUrls;
  final List<ImageModel> selectedImages = [];
  final Function(List<ImageModel> selectedImage)? onImageSelected;

  @override
  Widget build(BuildContext context) {

    bool loadedPreviousSelection = false;
    final controller = mediaController.instance;

    return danCircularContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Media image header
          // Folders dropdown
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Select Folder',
                    style: Theme
                        .of(context)
                        .textTheme
                        .headlineSmall,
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

              if(allowSelection) buildAddSelectedImageButton(),
            ],
          ),

          // Media images Header
          SizedBox(height: danSizes.spacebtwsections),

          Obx(() {
            // Get selected folder images
            List<ImageModel> images = _getSelectedFolderImages(controller);


            if(!loadedPreviousSelection) {
              if (alreadySelectedUrls != null &&
                  alreadySelectedUrls!.isNotEmpty) {
                // convert alreadySelectedUrls to a set for faster lookup
                final selectedUrlsSet = Set<String>.from(alreadySelectedUrls!);

                for (var image in images) {
                  image.isSelected.value = selectedUrlsSet.contains(image.url);
                  if (image.isSelected.value) {
                    selectedImages.add(image);
                  }
                }
              } else {
                // if alreadySelectedUrls is null or empty, set all images to not select
                for (var image in images) {
                  image.isSelected.value = false;
                }
              }
               loadedPreviousSelection = true;
            }

            // loader
            if (controller.loading.value && images.isEmpty) {
              return const danLoaderAnimation();
            }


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
                  children: images.map((image) =>
                      GestureDetector(
                        onTap: () => Get.dialog(imagePopUp(image: image)),
                        child: SizedBox(
                          width: 140,
                          height: 180,
                          child: Column(
                            children: [
                              allowSelection ? _buildListWithCheckBox(image) : _buildSimpleList(image),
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


  List<ImageModel> _getSelectedFolderImages(mediaController controller) {
    List<ImageModel> images = [];

    if (controller.selectedPath.value == MediaCategory.banners) {
      images = controller.allBannerImages.where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.brands) {
      images = controller.allBrandImages.where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.categories) {
      images =
          controller.allCategoryImages.where((image) => image.url.isNotEmpty)
              .toList();
    } else if (controller.selectedPath.value == MediaCategory.products) {
      images =
          controller.allProductImages.where((image) => image.url.isNotEmpty)
              .toList();
    } else if (controller.selectedPath.value == MediaCategory.users) {
      images = controller.allUserImages.where((image) => image.url.isNotEmpty)
          .toList();
    }
    return images;
  }


  Widget _buildEmptyAnimationWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: danSizes.lg * 3),
      child: danAnimationLoaderWidget(
        height: 300,
        width: 300,
        text: 'Select your desired folder',
        animation: danImage.boxAnimation,
        style: Theme
            .of(context)
            .textTheme
            .titleLarge,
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


  Widget _buildListWithCheckBox(ImageModel image) {
    return Stack(
      children: [
        danRoundedImage(
          width: 140,
          height: 140,
          padding: danSizes.sm,
          image: image.url,
          imageType: ImageType.network,
          margin: danSizes.spacebtwItems / 2,
          backgroundColor: danColors.primaryBackground,
        ),

        Positioned(
          top: danSizes.md,
          right: danSizes.md,
          child: Obx(() =>
              Checkbox(
                value: image.isSelected.value,
                onChanged: (selected) {
                  if(selected != null) {
                    image.isSelected.value = selected;

                    if(selected){

                      if(!allowMultipleSelection) {
                        // if multiple selection is not allowed, uncheck other check boxes

                        for(var otherImages in selectedImages) {
                          if(otherImages != image) {
                            otherImages.isSelected.value = false;
                          }
                        }
                        selectedImages.clear();
                      }

                      selectedImages.add(image);
                    } else {
                      selectedImages.remove(image);
                    }
                  }

                },
              )),
        )
      ],
    );
  }


  Widget buildAddSelectedImageButton() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          child: OutlinedButton.icon(
            onPressed: () => Get.back(),
            label: Text('Close'),
            icon: Icon(Iconsax.close_circle),
          ),
        ),

        SizedBox(width: danSizes.spacebtwItems,),

        SizedBox(
          width: 120,
          child: ElevatedButton.icon(
            label: Text('Add'),
            icon: Icon(Iconsax.image),
            onPressed: () => Get.back(result: selectedImages),
          ),
        )
      ],
    );
  }
}
