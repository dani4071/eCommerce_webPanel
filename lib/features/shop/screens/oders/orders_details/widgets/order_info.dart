import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/shimmers/shimmer_effect.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class orderInfo extends StatelessWidget {
  const orderInfo({super.key, required this.order});

  final orderModel order;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(orderController());
    controller.orderStatus.value = order.status;
    return danCircularContainer(
      backgroundColor: Colors.grey,
      padding: EdgeInsets.all(danSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Text('Order Information', style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: danSizes.spacebtwsections,),


          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date'),
                    Text(order.formattedOrderDate, style: Theme.of(context).textTheme.bodyLarge,),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  children: [
                    Text('Items'),
                    Text('${order.items.length} Items', style: Theme.of(context).textTheme.bodyLarge,),
                  ],
                ),
              ),
              
              
              Expanded(
                flex: danDeviceUtils.isMobileScreen(context) ? 2 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Status'),
                    Obx(
                      (){
                        if (controller.statusLoader.value) return danShimmerEffect(width: double.infinity, height: 55);
                        return danCircularContainer(
                        radius: danSizes.cardRadiusSm,
                        padding: EdgeInsets.symmetric(horizontal: danSizes.sm, vertical: 0),
                        backgroundColor: danHelperFunction.getOrderStatusColor(controller.orderStatus.value).withOpacity(0.1),
                        child: DropdownButton<OrderStatus>(
                          padding: EdgeInsets.symmetric(vertical: 0),
                          value: controller.orderStatus.value,
                          onChanged: (OrderStatus? newValue) {
                            if (newValue != null) {
                              controller.updateOrderStatus(order, newValue);
                            }
                          },
                          items: OrderStatus.values.map((OrderStatus status) {
                            return DropdownMenuItem<OrderStatus>(
                              value: status,
                              child: Text(
                                status.name.capitalize.toString(),
                                style: TextStyle(color: danHelperFunction.getOrderStatusColor(order.status)),
                              ),
                            );
                          }).toList(),
                        ),

                      );}
                    )
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total'),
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
