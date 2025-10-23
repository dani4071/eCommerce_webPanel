import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/models/banner_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';


class editBannerForm extends StatelessWidget {
  const editBannerForm({super.key, required this.banner});


  final bannerModel banner;

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      width: 500,
      backgroundColor: Colors.pink,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            SizedBox(height: danSizes.sm,),
            Text('Edit Banner', style: Theme
                .of(context)
                .textTheme
                .headlineMedium,),
            SizedBox(height: danSizes.spacebtwsections,),

            // Image Uploader & Featured Checkbox
            Column(
              children: [
                GestureDetector(
                  child: danRoundedImage(
                    width: 400,
                    height: 200,
                    backgroundColor: danColors.primaryBackground,
                    image: danImage.t2AppLogo,
                    imageType: ImageType.asset,
                  ),
                ),

                SizedBox(height: danSizes.spacebtwItems,),
                TextButton(onPressed: (){}, child: Text('Select Image')),
              ],
            ),

            SizedBox(height: danSizes.spacebtwInputFields,),


            Text('Make your Banner Active or InActive', style: Theme.of(context).textTheme.bodyMedium,),
            CheckboxMenuButton(value: true, onChanged: (value){}, child: Text('Active')),
            SizedBox(height: danSizes.spacebtwInputFields,),

            // Dropdown Menu Screens
            DropdownButton<String>(value: 'search', onChanged: (String? newValue) {}, items: [
              DropdownMenuItem<String>(value: 'home', child: Text('Home')),
              DropdownMenuItem<String>(value: 'search', child: Text('Search')),
            ],),

            SizedBox(height: danSizes.spacebtwInputFields * 2,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: (){}, child: Text('Edit')),
            ),

            SizedBox(height: danSizes.spacebtwInputFields * 2,),
          ],
        ),
      ),
    );
  }
}
