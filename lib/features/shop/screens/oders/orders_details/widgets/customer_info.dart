import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class orderCustomer extends StatelessWidget {
  const orderCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // personal info
        danCircularContainer(
          backgroundColor: Colors.pinkAccent,
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Customer', style: Theme.of(context).textTheme.headlineMedium,),
              SizedBox(height: danSizes.spacebtwsections,),
              Row(
                children: [
                  danRoundedImage(
                    padding: 0,
                    backgroundColor: danColors.primaryBackground,
                    image: danImage.t2AppLogo,
                    imageType: ImageType.asset,
                  ),
                  SizedBox(width: danSizes.spacebtwItems,),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Coding with T', style: Theme.of(context).textTheme.titleLarge, overflow: TextOverflow.ellipsis, maxLines: 1,),
                        Text('support@codingwithdan.com', overflow: TextOverflow.ellipsis, maxLines: 1,),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        SizedBox(height: danSizes.spacebtwsections,),

        // contact info
        SizedBox(
          width: double.infinity,
          child: danCircularContainer(
            backgroundColor: Colors.deepPurple,
            padding: EdgeInsets.all(danSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Contact Person', style: Theme.of(context).textTheme.headlineMedium,),
                SizedBox(height: danSizes.spacebtwsections,),
                Text('Coding with dan', style: Theme.of(context).textTheme.titleSmall,),
                SizedBox(height: danSizes.spacebtwItems / 2,),
                Text('support@codingwithdan.com', style: Theme.of(context).textTheme.titleSmall,),
                SizedBox(height: danSizes.spacebtwItems / 2,),
                Text('(+44) *** ****', style: Theme.of(context).textTheme.titleSmall,),
              ],
            ),
          ),
        ),
        SizedBox(height: danSizes.spacebtwsections,),

        // contact info
        SizedBox(
          width: double.infinity,
          child: danCircularContainer(
            padding: EdgeInsets.all(danSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Shipping Address', style: Theme.of(context).textTheme.headlineMedium,),
                SizedBox(height: danSizes.spacebtwsections,),
                Text('Daniel Nsofor LTD', style: Theme.of(context).textTheme.titleSmall,),
                SizedBox(height: danSizes.spacebtwItems / 2,),
                Text('22/37 Eke street ogbete enugu, united kingdom', style: Theme.of(context).textTheme.titleSmall,),
              ],
            ),
          ),
        ),
        SizedBox(height: danSizes.spacebtwsections,),


        // contact info: Adjust this address as per your needs
        SizedBox(
          width: double.infinity,
          child: danCircularContainer(
            padding: EdgeInsets.all(danSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Billing Address', style: Theme.of(context).textTheme.headlineMedium,),
                SizedBox(height: danSizes.spacebtwsections,),
                Text('Daniel Nsofor LTD', style: Theme.of(context).textTheme.titleSmall,),
                SizedBox(height: danSizes.spacebtwItems / 2,),
                Text('22/37 Eke street ogbete enugu, united kingdom', style: Theme.of(context).textTheme.titleSmall,),
              ],
            ),
          ),
        ),
        SizedBox(height: danSizes.spacebtwsections,),
      ],
    );
  }
}
