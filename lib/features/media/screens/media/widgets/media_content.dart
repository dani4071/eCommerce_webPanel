import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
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
              Text('Select Folder', style: Theme.of(context).textTheme.headlineSmall,),
              SizedBox(width: danSizes.spacebtwItems,),
              mediaFolderDropDown(onChanged: (MediaCategory? newValue) {
                if(newValue != null) {
                  controller.selectedPath.value = newValue;
                }
              },),
            ],
          ),

          // Media images Header
          SizedBox(height: danSizes.spacebtwsections,),

          Wrap(
            alignment: WrapAlignment.start,
            spacing: danSizes.spacebtwItems / 2,
            runSpacing: danSizes.spacebtwItems / 2,
            children: [
              danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),danRoundedImage(
                width: 90,
                height: 90,
                padding: danSizes.sm,
                imageType: ImageType.asset,
                image: danImage.darkAppLogo2,
                backgroundColor: danColors.primaryBackground,
              ),
            ],
          ),

          // load more media button
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: danSizes.spacebtwItems
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: danSizes.buttonwidth,
                  child: ElevatedButton.icon(
                    onPressed: (){},
                    label: Text('Load More'),
                    icon: Icon(Iconsax.arrow_down),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
