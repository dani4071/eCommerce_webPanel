import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class productAddictionImages extends StatelessWidget {
  const productAddictionImages({
    super.key,
    required this.additionalProductImagesURLs,
    this.onTapToAddImage,
    this.onTapToRemoveImage,
  });

  final RxList<String> additionalProductImagesURLs;
  final void Function()? onTapToAddImage;
  final void Function(int index)? onTapToRemoveImage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Column(
        children: [
          // Section to Add Additional Product Images
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: onTapToAddImage,
              child: danCircularContainer(
                child: Center(
                  child: Column(
                    children: [
                      Image.asset(danImage.t2AppLogo, width: 50, height: 50),
                      Text('Add Additional Product Images'),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Section to Display uploaded Image
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    height: 80,
                    child: _uploadedImagesOrEmptyList(),
                  ),
                ),
                SizedBox(width: danSizes.spacebtwItems / 2),

                // Add More Images Button
                danCircularContainer(
                  width: 80,
                  height: 80,
                  showBorder: true,
                  borderColor: danColors.lightGrey,
                  backgroundColor: danColors.white,
                  onTap: onTapToAddImage,
                  child: Center(child: Icon(Iconsax.add)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget to Display Either Uploaded Images or Empty List
  Widget _uploadedImagesOrEmptyList() {
    return emptyList();
  }

  // Widget to Display Empty List Placeholder
  Widget emptyList() {
    return ListView.separated(
      itemCount: 6,
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) =>
          SizedBox(width: danSizes.spacebtwItems / 2),
      itemBuilder: (context, index) => danCircularContainer(
        backgroundColor: danColors.primaryBackground,
        width: 80,
        height: 80,
      ),
    );
  }

  ListView _uploadedImages() {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: additionalProductImagesURLs.length,
      separatorBuilder: (context, index) =>
          SizedBox(width: danSizes.spacebtwItems / 2),
      itemBuilder: (context, index) {
        final image = additionalProductImagesURLs[index];
        return danImageUploader(
          top: 0,
          right: 0,
          width: 80,
          height: 80,
          left: null,
          bottom: null,
          image: image,
          icon: Iconsax.trash,
          imageType: ImageType.network,
          onIconButtonPressed: () => onTapToRemoveImage!(index),
        );
      },
    );
  }
}
