import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/order/order_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/customer_info.dart';
import '../widgets/order_info.dart';
import '../widgets/order_items.dart';
import '../widgets/order_transaction.dart';


class orderDetailsDesktopScreen extends StatelessWidget {
  const orderDetailsDesktopScreen({super.key, required this.order});


  final orderModel order;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            children: [

              // BreadCrumbs
              danBreadCrumbsWithHeading(returnToPreviousScreen: true, heading: order.id.toString(), breadcrumbItems: [danRoutes.orders, 'Details']),
              SizedBox(height: danSizes.spacebtwsections,),


              // Body
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // left side Order information
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [

                        // order info
                        orderInfo(order: order,),
                        SizedBox(height: danSizes.spacebtwsections,),

                        // items
                        orderItems(order: order,),
                        SizedBox(height: danSizes.spacebtwsections,),


                        // transaction
                        orderTransaction(order: order,),
                      ],
                    ),
                  ),

                  SizedBox(width: danSizes.spacebtwsections,),

                  // Right side order details
                  Expanded(
                    child: Column(
                      children: [
                        // customer info
                        orderCustomer(order: order,),
                        SizedBox(height: danSizes.spacebtwsections,),
                      ],
                    ),
                  )
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
