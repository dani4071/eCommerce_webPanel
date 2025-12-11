import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:ecommerce_admin_panel/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';

class orderItems extends StatelessWidget {
  const orderItems({super.key, required this.order});

  final orderModel order;

  @override
  Widget build(BuildContext context) {

    final subTotal = order.items.fold(0.0, (previousValue, element) => previousValue + (element.price * element.quantity));

    return danCircularContainer(
      backgroundColor: Colors.greenAccent,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Items', style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.spacebtwsections,),



          // Items
          ListView.separated(
            shrinkWrap: true,
            itemCount: order.items.length,
            physics: NeverScrollableScrollPhysics(),
            separatorBuilder: (_, __) => SizedBox(height: danSizes.spacebtwItems,),
            itemBuilder: (_, index) {
              final item = order.items[index];
              return Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        danRoundedImage(
                          backgroundColor: danColors.primaryBackground,
                          imageType: item.image != null ? ImageType.network : ImageType.asset,
                          image: item.image ?? danImage.t2AppLogo,
                        ),
                        SizedBox(width: danSizes.spacebtwItems,),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: Theme.of(context).textTheme.titleMedium,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                              if(item.selectedVariation != null)
                                Text(item.selectedVariation!.entries.map((e) => ('${e.key} : ${e.value} ')).toString())
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: danSizes.spacebtwItems,),
                  SizedBox(
                    width: danSizes.xl * 2,
                    child: Text('\$${item.price.toStringAsFixed(1)}', style: Theme.of(context).textTheme.bodyLarge,),
                  ),
                  SizedBox(
                    width: danDeviceUtils.isMobileScreen(context) ? danSizes.xl * 1.4 : danSizes.xl * 2,
                    child: Text(item.quantity.toString(), style: Theme.of(context).textTheme.bodyLarge,),
                  ),
                  SizedBox(
                    width: danDeviceUtils.isMobileScreen(context) ? danSizes.xl * 1.4 : danSizes.xl * 2,
                    child: Text('\$${item.totalAmount}', style: Theme.of(context).textTheme.bodyLarge,),
                  )
                ],
              );
            },
          ),

          SizedBox(height: danSizes.spacebtwsections,),

          // items total
          danCircularContainer(
            padding: EdgeInsets.all(danSizes.defaultSpace),
            backgroundColor: danColors.primaryBackground,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Subtotal', style: Theme.of(context).textTheme.titleLarge,),
                    Text('\$$subTotal', style: Theme.of(context).textTheme.titleLarge,),
                  ],
                ),
                SizedBox(height: danSizes.spacebtwItems,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Discount', style: Theme.of(context).textTheme.titleLarge,),
                    Text('\$0.00', style: Theme.of(context).textTheme.titleLarge,),
                  ],
                ),

                SizedBox(height: danSizes.spacebtwItems,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Shipping', style: Theme.of(context).textTheme.titleLarge,),
                    Text(
                      '\$${order.shippingCost.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  ],
                ),
                SizedBox(height: danSizes.spacebtwItems,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Tax', style: Theme.of(context).textTheme.titleLarge,),
                    Text(
                      '\$${order.taxCost.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  ],
                ),
                SizedBox(height: danSizes.spacebtwItems,),
                Divider(),
                SizedBox(height: danSizes.spacebtwItems,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: Theme.of(context).textTheme.titleLarge,),
                    Text(
                      '\$${order.totalAmount.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
