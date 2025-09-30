import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../routes/routes.dart';
import 'menu/menu_item.dart';


class danSiderBar extends StatelessWidget {
  const danSiderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: BeveledRectangleBorder(),
      child: Container(
        decoration: BoxDecoration(
          //color: danColors.white,
          color: Colors.yellow,
          border: Border(
            right: BorderSide(color: danColors.lightGrey, width: 1),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              danRoundedImage(
                width: 100,
                height: 100,
                image: danImage.t2AppLogo,
                backgroundColor: Colors.transparent,
              ),
              SizedBox(height: danSizes.spacebtwsections,),
              Padding(
                padding: EdgeInsets.all(danSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('MENU', style: Theme.of(context).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2),),


                    danMenuItem(route: danRoutes.dashboard, icon: Iconsax.status, itemName: 'Dashboard',),
                    danMenuItem(route: danRoutes.media, icon: Iconsax.image, itemName: 'Media',),
                    danMenuItem(route: danRoutes.categories, icon: Iconsax.category_2, itemName: 'Categories',),
                    // danMenuItem(route: danRoutes.responsiveDesignTutorialScreen, icon: Iconsax.picture_frame, itemName: 'Banners',),

                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

