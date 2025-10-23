
import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/common/widgets/images/danRounded_image.dart';
import 'package:ecommerce_admin_panel/utils/constants/colors.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/device/device_utility.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class productAttributes extends StatelessWidget {
  const productAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(color: danColors.primaryBackground,),
        SizedBox(height: danSizes.spacebtwsections,),

        Text('Add Product Attributes', style: Theme.of(context).textTheme.headlineSmall,),
        SizedBox(height: danSizes.spacebtwItems,),

        // Form to add new attribute
        Form(
          child: danDeviceUtils.isDesktopScreen(context) ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildAttributeName(),
              ),
              SizedBox(width: danSizes.spacebtwItems,),
              Expanded(
                flex: 2,
                child: _buildAttributeTextField(),
              ),
              SizedBox(width: danSizes.spacebtwItems,),
              _buildAddAttributeButton(),
            ],
          ) : Column(
            children: [
              _buildAttributeName(),
              SizedBox(height: danSizes.spacebtwItems,),
              _buildAttributeTextField(),
              SizedBox(height: danSizes.spacebtwItems,),
              _buildAddAttributeButton(),
            ],
          )
        ),

        SizedBox(height: danSizes.spacebtwsections,),

        // List of added attributes
        Text('All Attributes', style: Theme.of(context).textTheme.headlineSmall,),
        SizedBox(height: danSizes.spacebtwItems,),

        // Display added attributes in a rounded container
        danCircularContainer(
          backgroundColor: danColors.primary,
          child: Column(
            children: [
              buildAttributeList(context),
              buildEmptyAttribute(),
            ],
          ),
        ),

        SizedBox(height: danSizes.spacebtwsections,),

        // generate variation button
        Center(
          child: SizedBox(
            width: 200,
            child: ElevatedButton.icon(
              icon: Icon(Iconsax.activity),
              label: Text('Generate Variation'),
              onPressed: () {},
            ),
          ),
        )
      ],
    );
  }




  Column buildEmptyAttribute()
  {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            danRoundedImage(
              width: 150,
              height: 80,
              imageType: ImageType.asset,
                image: danImage.t2AppLogo,
            )
          ],
        ),
        SizedBox(height: danSizes.spacebtwItems,),
        Text('There are no attribute for this product'),
      ],
    );
  }


  ListView buildAttributeList(BuildContext context)
  {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 3,
      separatorBuilder: (_, __) => SizedBox(height: danSizes.spacebtwItems,),
      itemBuilder: (_, index) {
        return Container(
          decoration: BoxDecoration(
            color: danColors.white,
            borderRadius: BorderRadius.circular(danSizes.borderRadiusLg),
          ),
          child: ListTile(
            title: Text('Color'),
            subtitle: Text('Green, Orange, Pink'),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(
                Iconsax.trash,
                color: danColors.error,
              ),
            ),
          ),
        );
      },
    );
  }

  // Build button to add a new attribute
  SizedBox _buildAddAttributeButton()
  {
    return SizedBox(
      width: 100,
      child: ElevatedButton.icon(
        onPressed: (){},
        icon: Icon(Iconsax.add),
        style: ElevatedButton.styleFrom(
          foregroundColor: danColors.black,
          backgroundColor: danColors.secondary,
          side: BorderSide(color: danColors.secondary),
        ),
        label: Text('Add'),
      ),
    );
  }

  // Build Text form Field for attribute name
  TextFormField _buildAttributeName()
  {
    return TextFormField(
      validator: (value) => danValidator.validateEmptyText('Attribute Name', value),
      decoration: InputDecoration(labelText: 'Attribute Name', hintText: 'Color, Size, Material'),
    );
  }


  // Build text form field for attribute
  SizedBox _buildAttributeTextField()
  {
    return SizedBox(
      height: 80,
      child: TextFormField(
        expands: true,
        maxLines: null,
        textAlign: TextAlign.start,
        keyboardType: TextInputType.multiline,
        textAlignVertical: TextAlignVertical.top,
        validator: (value) => danValidator.validateEmptyText('Attribute Field', value),
        decoration: InputDecoration(
          labelText: 'Attribute',
          hintText: 'Add attribute separated by | Example: Green | Blue | Yellow',
          alignLabelWithHint: true,
        ),
      ),
    );
  }
}
