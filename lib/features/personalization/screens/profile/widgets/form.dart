import 'package:ecommerce_admin_panel/common/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class profileForm extends StatelessWidget {
  const profileForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        danCircularContainer(
          padding: EdgeInsets.symmetric(vertical: danSizes.lg, horizontal: danSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile Details', style: Theme.of(context).textTheme.headlineSmall,),
              SizedBox(height: danSizes.spacebtwsections,),

              // First and Last Name
              Form(
                child: Column(
                  children: [
                    Row(
                      children: [
                        // First Name
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: 'Last Name',
                              label: Text('Last Name'),
                              prefixIcon: Icon(Iconsax.user),
                            ),
                            validator: (value) => danValidator.validateEmptyText('Last Name', value),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: danSizes.spacebtwInputFields,),

                    // Email and Phone
                    Row(
                      children: [
                        // First Name
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: 'Email',
                              label: Text('Email'),
                              prefixIcon: Icon(Iconsax.forward),
                              enabled: false,
                            ),
                          ),
                        ),
                        SizedBox(width: danSizes.spacebtwItems,),
                        // Last Name
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: 'Phone Number',
                              label: Text('Phone Number'),
                              prefixIcon: Icon(Iconsax.mobile),
                            ),
                            validator: (value) => danValidator.validateEmptyText('Phone Number', value),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(height: danSizes.spacebtwsections,),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () {}, child: Text('Update Profile')),
              )
            ],
          ),
        )
      ],
    );
  }
}
