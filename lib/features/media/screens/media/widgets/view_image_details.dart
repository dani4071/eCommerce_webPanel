import 'package:clipboard/clipboard.dart';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class imagePopUp extends StatelessWidget {
  final ImageModel image;

  const imagePopUp({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Dialog(
        // define the shape of the dialog
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(danSizes.borderRadiusLg),
        ),
        child: danCircularContainer(
          // set the width of the rounded container based on the screen size
          width: danDeviceUtils.isDesktopScreen(context)
              ? MediaQuery.of(context).size.width * 0.4
              : double.infinity,
          padding: EdgeInsets.all(danSizes.spacebtwItems),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // display the image with an option to close the dialog.
              SizedBox(
                child: Stack(
                  children: [
                    // display the image with rounded container
                    danCircularContainer(
                      backgroundColor: danColors.primaryBackground,
                      child: danRoundedImage(
                        image: image.url,
                        applyImageRadius: true,
                        height: MediaQuery.of(context).size.height * 0.4,
                        width: danDeviceUtils.isDesktopScreen(context)
                            ? MediaQuery.of(context).size.width * 0.4
                            : double.infinity,
                        imageType: ImageType.network,
                      ),
                    ),
                    // close icon button positioned at the top right corner
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(Iconsax.close_circle),
                      ),
                    ),
                  ],
                ),
              ),

              Divider(),
              SizedBox(height: danSizes.spacebtwItems),

              // Display various metadata about the image
              // include image name, path, type, size, creation and modification date, and url.
              // also provide am option to copy the image url
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Image Name:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      image.filename,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),

              // Display the image url with an option to copy it.
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Image Url:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      image.url,
                      style: Theme.of(context).textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        FlutterClipboard.copy(image.url).then(
                          (value) =>
                              danLoaders.customToast(message: 'URL copied!'),
                        );
                      },
                      child: Text('Copy URL'),
                    ),
                  ),
                ],
              ),

              // Display a button to delete the image
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 300,
                    child: TextButton(
                      onPressed: () => mediaController.instance.removeCloudImageConfirmation(image),
                      child: Text(
                        'Delete Image',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
