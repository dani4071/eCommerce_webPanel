import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import '../../../../../../data/model/user_model.dart';

class customerInfo extends StatelessWidget {
  const customerInfo({super.key, required this.customer});

  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      padding: EdgeInsets.all(danSizes.defaultSpace),
      backgroundColor: Colors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Customer Information', style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.spacebtwsections,),


          // personal Info card
          Row(
            children: [
              danRoundedImage(
                padding: 0,
                backgroundColor: danColors.primaryBackground,
                image: customer.profilePicture.isNotEmpty ? customer.profilePicture : danImage.t2AppLogo,
                imageType: customer.profilePicture.isNotEmpty ? ImageType.network : ImageType.asset,
              ),

              SizedBox(width: danSizes.spacebtwItems,),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(customer.fullName, style: Theme.of(context).textTheme.titleLarge, overflow: TextOverflow.ellipsis, maxLines: 1,),
                    Text(customer.email, overflow: TextOverflow.ellipsis, maxLines: 1,),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: danSizes.spacebtwsections,),

          // Meta Data
          Row(
            children: [
              SizedBox(width: 120, child: Text('Username'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text(customer.userName, style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems,),

          Row(
            children: [
              SizedBox(width: 120, child: Text('Country'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text('UK', style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),

          SizedBox(height: danSizes.spacebtwItems,),
          Row(
            children: [
              SizedBox(width: 120, child: Text('Phone Number'),),
              Text(':'),
              SizedBox(width: danSizes.spacebtwItems / 2,),
              Expanded(child: Text(customer.phoneNumber, style: Theme.of(context).textTheme.titleMedium,)),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems,),

          // Divider
          Divider(),
          SizedBox(height: danSizes.spacebtwItems,),


          //Additional Details
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Last Order', style: Theme.of(context).textTheme.titleLarge,),
                    Text('7 Days Ago, #[34f43]'),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Average Order Value', style: Theme.of(context).textTheme.titleLarge,),
                    Text('\$345'),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: danSizes.spacebtwItems,),


          // Additional Details Cont.
          Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Registered', style: Theme.of(context).textTheme.titleLarge,),
                    /// TODO: needs attention
                    // Text(customer.formattedDate),
                    Text('Today!'),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email Marketing', style: Theme.of(context).textTheme.titleLarge,),
                    Text('Subscribed'),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
