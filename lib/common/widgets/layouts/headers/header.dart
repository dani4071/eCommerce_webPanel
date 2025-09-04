import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/image_strings.dart';


class danHeader extends StatelessWidget implements PreferredSizeWidget {

  final GlobalKey<ScaffoldState>? scaffoldKey;

  const danHeader({super.key, this.scaffoldKey});


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: danColors.white,
        border: Border(
          bottom: BorderSide(color: danColors.lightGrey, width: 1),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: danSizes.md, vertical: danSizes.sm),
      child: AppBar(
        leading: !danDeviceUtils.isDesktopScreen(context) ? IconButton(onPressed: () => scaffoldKey?.currentState?.openDrawer(), icon: Icon(Iconsax.menu)) : null,

        // search field
        title: danDeviceUtils.isDesktopScreen(context) ? SizedBox(
          width: 400,
          child: TextFormField(
            decoration: InputDecoration(prefixIcon: Icon(Iconsax.search_normal), hintText: "Search anything..."),
          ),
        ) : null,
        actions: [
          // Search Icon on mobile
          if(!danDeviceUtils.isDesktopScreen(context)) IconButton(onPressed: (){}, icon: Icon(Iconsax.search_normal)),

          // notification icon
          IconButton(onPressed: () {}, icon: Icon(Iconsax.notification)),
          SizedBox(width: danSizes.spacebtwItems / 2,),

          // User data
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              danRoundedImage(
                width: 40,
                padding: 2,
                height: 40,
                imageType: ImageType.asset,
                image: danImage.facebook,
              ),

              SizedBox(width: danSizes.sm,),

              // Name and Email
              if(!danDeviceUtils.isMobileScreen(context))
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Coding with Dan', style: Theme.of(context).textTheme.titleLarge,),
                    Text('support@CodingwithDan.com', style: Theme.of(context).textTheme.labelMedium,),
                  ],
                )
            ],
          )
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(danDeviceUtils.appBarHeight() + 15);



}
