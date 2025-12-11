import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class orderTransaction extends StatelessWidget {
  const orderTransaction({super.key, required this.order,});

  final orderModel order;

  @override
  Widget build(BuildContext context) {
    return danCircularContainer(
      backgroundColor: Colors.yellow,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Transaction', style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.spacebtwsections,),


          // Adjust as per your needs
          Row(
            children: [

              Expanded(
                flex: danDeviceUtils.isMobileScreen(context) ? 2 : 1,
                child: Row(
                  children: [
                    danRoundedImage(imageType: ImageType.asset, image: danImage.t2AppLogo,),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Payment via ${order.paymentMethod.capitalize}',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),

                          // Adjust your payment method fee if any
                          Text('${order.paymentMethod.capitalize} fee \$25',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),


              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date', style: Theme.of(context).textTheme.labelMedium,),
                    Text('April 21, 2025', style: Theme.of(context).textTheme.bodyLarge,),
                  ],
                ),
              ),


              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total', style: Theme.of(context).textTheme.labelMedium,),
                    Text('\$${order.totalAmount}', style: Theme.of(context).textTheme.bodyLarge,),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
