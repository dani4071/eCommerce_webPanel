import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_details_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class orderCustomer extends StatelessWidget {
  const orderCustomer({super.key, required this.order});

  final orderModel order;

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(orderDetailsController());
    controller.order.value = order;
    controller.getCustomerOfCurrentOrder();

    print('++++++++++++++++++++++++++++++++');
    print(order);

    return Obx(
      () => Column(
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
                      image: controller.customer.value.profilePicture.isNotEmpty ? controller.customer.value.profilePicture : danImage.t2AppLogo,
                      imageType: controller.customer.value.profilePicture.isNotEmpty ? ImageType.network : ImageType.asset,
                    ),
                    SizedBox(width: danSizes.spacebtwItems,),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.customer.value.fullName, style: Theme.of(context).textTheme.titleLarge, overflow: TextOverflow.ellipsis, maxLines: 1,),
                          Text(controller.customer.value.email, overflow: TextOverflow.ellipsis, maxLines: 1,),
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
            child: GestureDetector(
              onTap: () {
                controller.getCustomerOfCurrentOrder();
              },
              child: danCircularContainer(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.all(danSizes.defaultSpace),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact Person', style: Theme.of(context).textTheme.headlineMedium,),
                    SizedBox(height: danSizes.spacebtwsections,),
                    Text(controller.customer.value.fullName, style: Theme.of(context).textTheme.titleSmall,),
                    SizedBox(height: danSizes.spacebtwItems / 2,),
                    Text(controller.customer.value.email, style: Theme.of(context).textTheme.titleSmall,),
                    SizedBox(height: danSizes.spacebtwItems / 2,),
                    Text('+2348135997383', style: Theme.of(context).textTheme.titleSmall,),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: danSizes.spacebtwsections,),

          // Shipping info
          SizedBox(
            width: double.infinity,
            child: danCircularContainer(
              backgroundColor: Colors.red,
              padding: EdgeInsets.all(danSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Shipping Address', style: Theme.of(context).textTheme.headlineMedium,),
                  SizedBox(height: danSizes.spacebtwsections,),
                  Text(order.shippingAddress != null ? order.shippingAddress!.name : '', style: Theme.of(context).textTheme.titleSmall,),
                  // Text(order.shippingAddress?.city == null ? "True" : 'false', style: Theme.of(context).textTheme.titleSmall,),
                  // Text(order.paymentMethod, style: Theme.of(context).textTheme.titleSmall,),
                  SizedBox(height: danSizes.spacebtwItems / 2,),
                  Text(order.shippingAddress != null ? order.shippingAddress!.toString() : '', style: Theme.of(context).textTheme.titleSmall,),
                ],
              ),
            ),
          ),
          SizedBox(height: danSizes.spacebtwsections,),


          // contact info: Adjust this address as per your needs
          SizedBox(
            width: double.infinity,
            child: danCircularContainer(
              backgroundColor: Colors.orange,
              padding: EdgeInsets.all(danSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Billing Address', style: Theme.of(context).textTheme.headlineMedium,),
                  SizedBox(height: danSizes.spacebtwsections,),
                  Text(order.billingAddressSameAsShipping ? order.shippingAddress!.name : order.billingAddress!.name, style: Theme.of(context).textTheme.titleSmall,),
                  // Text(order.billingAddressSameAsShipping ? order.billingAddress!.name : order.billingAddress!.name, style: Theme.of(context).textTheme.titleSmall,),
                  // Text('yup', style: Theme.of(context).textTheme.titleSmall,),
                  SizedBox(height: danSizes.spacebtwItems / 2,),
                  Text(order.billingAddressSameAsShipping ? order.shippingAddress!.toString() : order.billingAddress!.toString(), style: Theme.of(context).textTheme.titleSmall,),
                  // Text('yeahh', style: Theme.of(context).textTheme.titleSmall,),
                ],
              ),
            ),
          ),
          SizedBox(height: danSizes.spacebtwsections,),
        ],
      ),
    );
  }
}
