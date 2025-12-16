import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/personalization/controllers/settings_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
              Row(
                children: [
                  Obx(
                    () => danRoundedImage(
                      width: 60,
                      height: 60,
                      padding: 0,
                      margin: danSizes.sm,
                      backgroundColor: Colors.transparent,
                      imageType: settingsController.instance.settings.value.appLogo.isNotEmpty ? ImageType.network : ImageType.asset,
                      image: settingsController.instance.settings.value.appLogo.isNotEmpty ? settingsController.instance.settings.value.appLogo : danImage.t2AppLogo,
                    ),
                  ),
                  Expanded(
                    child: Obx(
                        () => Text(
                          settingsController.instance.settings.value.appName,
                          style: Theme.of(context).textTheme.headlineLarge,
                          overflow: TextOverflow.ellipsis,
                        )
                    ),
                  )
                ],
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
                    danMenuItem(route: danRoutes.brands, icon: Iconsax.dcube, itemName: 'Brands',),
                    danMenuItem(route: danRoutes.banners, icon: Iconsax.picture_frame, itemName: 'Banners',),
                    danMenuItem(route: danRoutes.products, icon: Iconsax.shopping_bag, itemName: 'Products',),
                    danMenuItem(route: danRoutes.customers, icon: Iconsax.profile_2user, itemName: 'Customers',),
                    danMenuItem(route: danRoutes.orders, icon: Iconsax.convert_3d_cube, itemName: 'Orders',),

                    // Other Menu Items
                    Text('OTHER', style: Theme.of(context).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2),),
                    danMenuItem(route: danRoutes.profile, icon: Iconsax.user, itemName: 'Profile',),
                    danMenuItem(route: danRoutes.settings, icon: Iconsax.setting_2, itemName: 'Settings',),


                    danMenuItem(route: 'logout', icon: Iconsax.logout, itemName: 'Logout',),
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

