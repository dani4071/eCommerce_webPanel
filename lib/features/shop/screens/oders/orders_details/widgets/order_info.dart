import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class orderInfo extends StatelessWidget {
  const orderInfo({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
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
                    // Text('${order.items.lenght} items', style: Theme.of(context).textTheme.bodyLarge,),
                    Text('items', style: Theme.of(context).textTheme.bodyLarge,),
                  ],
                ),
              ),
              
              
              Expanded(
                flex: danDeviceUtils.isMobileScreen(context) ? 2 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Status'),
                    danCircularContainer(
                      radius: danSizes.cardRadiusSm,
                      padding: EdgeInsets.symmetric(horizontal: danSizes.sm, vertical: 0),
                      backgroundColor: danHelperFunction.getOrderStatusColor(OrderStatus.pending).withOpacity(0.1),
                      child: DropdownButton<OrderStatus>(
                        padding: EdgeInsets.symmetric(vertical: 0),
                        value: OrderStatus.pending,
                        onChanged: (OrderStatus? newValue) {},
                        items: OrderStatus.values.map((OrderStatus status) {
                          return DropdownMenuItem<OrderStatus>(
                            value: status,
                            child: Text(
                              status.name.capitalize.toString(),
                              style: TextStyle(color: danHelperFunction.getOrderStatusColor(OrderStatus.pending)),
                            ),
                          );
                        }).toList(),
                      ),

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
