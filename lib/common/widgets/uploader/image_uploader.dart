import 'dart:typed_data';
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/icons/dan_circular_icon.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class danImageUploader extends StatelessWidget {
  const danImageUploader({
    super.key,
    this.image,
    this.onIconButtonPressed,
    this.memoryImage,
    this.width = 100,
    this.height = 100,
    required this.imageType,
    this.circular = false,
    this.icon = Iconsax.edit_2,
    this.top,
    this.bottom,
    this.right,
    this.left,
    this.loading = false,
  });

  final bool circular;
  final bool loading;
  final String? image;
  final ImageType imageType;
  final double width;
  final double height;
  final Uint8List? memoryImage;
  final IconData icon;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final void Function()? onIconButtonPressed;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        circular
            ? danRoundedImage(
                image: image,
                width: width,
                height: height,
                imageType: imageType,
                memoryImage: memoryImage,
                backgroundColor: danColors.primaryBackground,
              )
            : danRoundedImage(
                image: image,
                width: width,
                height: height,
                imageType: imageType,
                memoryImage: memoryImage,
                backgroundColor: danColors.primaryBackground,
              ),

        // Display the edit icon button on the top od the image
        Positioned(
          top: top,
          bottom: bottom,
          left: left,
          right: right,
          child: loading
              ? danCircularContainer(
                  width: danSizes.xl,
                  height: danSizes.xl,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    backgroundColor: danColors.primary,
                    color: Colors.white,
                  ),
                )
              : danCircularIcon(
                  iconn: icon,
                  size: danSizes.md,
                  color: Colors.white,
                  onPressed: onIconButtonPressed,
                  backGroundColor: danColors.primary.withOpacity(0.9),
                ),
        ),
      ],
    );
  }
}
