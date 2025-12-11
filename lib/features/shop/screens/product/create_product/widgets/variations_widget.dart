import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/create_product_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_image_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/controller/product/product_variation_controller.dart';
import 'package:ecommerce_admin_panel/features/shop/models/product_variation_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/create_product/create_product.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class productVariation extends StatelessWidget {
  const productVariation({super.key});

  @override
  Widget build(BuildContext context) {
    final variationController = productVariationController.instance;

    return Obx(
      () =>
          createProductController.instance.productType.value ==
              ProductType.variable
          ? danCircularContainer(
              child: Column(
                children: [
                  // product variation header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Product Variation',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      TextButton(
                        onPressed: () => variationController.removeVariations(context),
                        child: Text('Remove Variation'),
                      ),
                    ],
                  ),
                  SizedBox(height: danSizes.spacebtwItems),

                  // variation List
                  if(variationController.productVariations.isNotEmpty)
                  ListView.separated(
                    itemCount: variationController.productVariations.length,
                    shrinkWrap: true,
                    separatorBuilder: (_, __) => SizedBox(height: danSizes.spacebtwItems),
                    itemBuilder: (_, index) {
                      final variation = variationController.productVariations[index];
                      return _buildVariationTile(context, index, variation, variationController);
                    },
                  ),

                  // no variation message
                  _buildVarirationMessage(),
                ],
              ),
            )
          : SizedBox.shrink(),
    );
  }

  Widget _buildVariationTile(BuildContext context, int index, productVariationModel variation, productVariationController variationController) {
    return ExpansionTile(
      backgroundColor: danColors.lightGrey,
      collapsedBackgroundColor: danColors.lightGrey,
      childrenPadding: EdgeInsets.all(danSizes.md),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(danSizes.borderRadiusLg),
      ),
      title: Text(variation.attributeValues.entries.map((entry) => '${entry.key}: ${entry.value}').join(', ')),
      children: [
        // upload Variation Image
        Obx(
          ()=> danImageUploader(
            right: 0,
            left: null,
            imageType: variation.image.value.isNotEmpty ? ImageType.network : ImageType.asset,
            image: variation.image.value.isNotEmpty ? variation.image.value : danImage.t2AppLogo,
            onIconButtonPressed: () => productImageController.instance.selectedVariationImage(variation),
          ),
        ),

        SizedBox(height: danSizes.spacebtwInputFields),

        // Variation Stock and pricing
        Row(
          children: [
            Expanded(
              child: TextFormField(
                onChanged: (value) => variation.stock = int.parse(value),
                controller: variationController.stockControllersList[index][variation],
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  labelText: 'Stock',
                  hintText: 'Add Stock, only numbers are allowed',
                ),
              ),
            ),

            SizedBox(width: danSizes.spacebtwInputFields),
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
                ],
                decoration: InputDecoration(
                  labelText: 'Price',
                  hintText: 'Price with up-to 2 decimals',
                ),
                controller: variationController.priceControllersList[index][variation],
                onChanged: (value) => variation.price = double.parse(value),
              ),
            ),

            SizedBox(width: danSizes.spacebtwInputFields),

            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}$')),
                ],
                decoration: InputDecoration(
                  labelText: 'Discounted Price',
                  hintText: 'Price with up-to 2 decimals',
                ),
                onChanged: (value) => variation.salePrice = double.parse(value),
                controller: variationController.salePriceControllersList[index][variation],
              ),
            ),
          ],
        ),
        SizedBox(height: danSizes.spacebtwInputFields),

        // Variation Description
        TextFormField(
          onChanged: (value) => variation.description = value,
          controller: variationController.descriptionControllersList[index][variation],
          decoration: InputDecoration(
            labelText: 'Description',
            hintText: 'Add description of this variation...',
          ),
        ),

        SizedBox(height: danSizes.spacebtwsections),
      ],
    );
  }

  Widget _buildVarirationMessage()
  {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            danRoundedImage(
              width: 200,
              height: 200,
              imageType: ImageType.asset,
              image: danImage.t2AppLogo,
            ),
          ],
        ),

        SizedBox(height: danSizes.spacebtwItems),
        Text('There are no Variations added for this product'),
      ],
    );
  }
}
