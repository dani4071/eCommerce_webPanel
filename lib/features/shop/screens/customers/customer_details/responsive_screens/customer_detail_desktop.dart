import 'package:ecommerce_admin_panel/common/widgets/breadcrumbs/breadcrumbs_with_heading.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_details_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../data/model/user_model.dart';
import '../widgets/customer_info.dart';
import '../widgets/customer_orders.dart';
import '../widgets/shipping_address.dart';

class customerDetailsDesktopScreen extends StatelessWidget {
  const customerDetailsDesktopScreen({super.key, required this.customer});

  final UserModel customer;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(customerDetailsController());
    controller.customer.value = customer;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BreadCrumbs
              danBreadCrumbsWithHeading(
                returnToPreviousScreen: true,
                heading: customer.fullName,
                breadcrumbItems: [danRoutes.customers, 'Details'],
              ),
              SizedBox(height: danSizes.spacebtwsections,),


              // Body
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // left Side customer information
                  Expanded(
                    child: Column(
                      children: [
                        // Customer info
                        customerInfo(customer: customer),
                        SizedBox(height: danSizes.spacebtwsections,),


                        // Shipping Address
                        shippingAddress(),
                      ],
                    ),
                  ),

                  SizedBox(width: danSizes.spacebtwsections,),

                  // Right Side Customer Orders
                  Expanded(flex: 2, child: customerOrders(),),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
