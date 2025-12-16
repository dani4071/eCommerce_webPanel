import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/animation_loader.dart';
import 'package:ecommerce_admin_panel/common/widgets/loaders/loader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/customer/customer_details_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../table/data_table.dart';

class customerOrders extends StatelessWidget {
  const customerOrders({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = customerDetailsController.instance;
    controller.getCustomerOrders();
    return danCircularContainer(
      padding: EdgeInsets.all(danSizes.defaultSpace),
      backgroundColor: Colors.orange,
      child: Obx(() {

        if (controller.ordersLoading.value) return const danLoaderAnimation();
        if (controller.allCustomerOrders.isEmpty) {
          return danAnimationLoaderWidget(text: 'No Orders Found', animation: danImage.loadingAnimation);
        }

        final totalAmount = controller.allCustomerOrders.fold(0.0, (previousValue, element) => previousValue + element.totalAmount);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Orders',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: 'Total Spent '),
                      TextSpan(
                        text: '\$${totalAmount.toString()}',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge!.apply(color: danColors.primary),
                      ),
                      TextSpan(
                        text: ' on ${controller.allCustomerOrders.length} Orders',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: danSizes.spacebtwItems),
            TextFormField(
              controller: controller.searchTextController,
              onChanged: (query) => controller.searchQuery(query),
              decoration: InputDecoration(
                hintText: 'Search Orders',
                prefixIcon: Icon(Iconsax.search_normal),
              ),
            ),
            SizedBox(height: danSizes.spacebtwsections),
            customerOrderTable(),
          ],
        );
      }),
    );
  }
}
