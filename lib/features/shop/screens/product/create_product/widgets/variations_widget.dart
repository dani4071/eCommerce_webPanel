import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/common/widgets/uploader/image_uploader.dart';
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
    return danCircularContainer(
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
              TextButton(onPressed: () {}, child: Text('Remove Variation')),
            ],
          ),
          SizedBox(height: danSizes.spacebtwItems),

          // variation List
          ListView.separated(
            itemCount: 2,
            shrinkWrap: true,
            separatorBuilder: (_, __) =>
                SizedBox(height: danSizes.spacebtwItems),
            itemBuilder: (_, index) {
              return _buildVariationTile();
            },
          ),

          // no variation message
          _buildVarirationMessage(),
        ],
      ),
    );
  }

  Widget _buildVariationTile()
  {
    return ExpansionTile(
      backgroundColor: danColors.lightGrey,
      collapsedBackgroundColor: danColors.lightGrey,
      childrenPadding: EdgeInsets.all(danSizes.md),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(danSizes.borderRadiusLg),
      ),
      title: Text('Color: Green'),
      children: [
        // upload Variation Image
        danImageUploader(
          right: 0,
          left: null,
          imageType: ImageType.asset,
          image: danImage.t2AppLogo,
          onIconButtonPressed: () {},
        ),

        SizedBox(height: danSizes.spacebtwInputFields),

        // Variation Stock and pricing
        Row(
          children: [
            Expanded(
              child: TextFormField(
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
              ),
            ),
          ],
        ),
        SizedBox(height: danSizes.spacebtwInputFields),

        // Variation Description
        TextFormField(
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
