import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class productStockAndPricing extends StatelessWidget {
  const productStockAndPricing({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = createProductController.instance;
    return Obx(() =>
      controller.productType.value == ProductType.single
          ? Form(
        key: controller.stockPriceFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Stock
            FractionallySizedBox(
              widthFactor: 0.45,
              child: TextFormField(
                decoration: InputDecoration(labelText: 'Stock',
                    hintText: 'Add Stock, only numbers are available'),
                controller: controller.stock,
                validator: (value) =>
                    danValidator.validateEmptyText('Stock', value),
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly
                ],
              ),
            ),
            SizedBox(height: danSizes.spacebtwInputFields,),


            // Pricing
            Row(
              children: [

                // Price
                Expanded(
                  child: TextFormField(
                    controller: controller.price,
                    decoration: InputDecoration(labelText: 'Price',
                        hintText: 'Price with up-to 2 decimals'),
                    validator: (value) =>
                        danValidator.validateEmptyText('Price', value),
                    keyboardType: TextInputType.numberWithOptions(
                        decimal: true),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^\d+\.?\d{0,2}$')),
                    ],
                  ),
                ),

                SizedBox(width: danSizes.spacebtwItems,),

                // Sale Price
                Expanded(
                  child: TextFormField(
                    controller: controller.salePrice,
                    decoration: InputDecoration(labelText: 'Discounted Price',
                        hintText: 'Price with up-to 2 decimals'),
                    keyboardType: TextInputType.numberWithOptions(
                        decimal: true),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^\d+\.?\d{0,2}$')),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ) : SizedBox.shrink(),
    );
  }
}
