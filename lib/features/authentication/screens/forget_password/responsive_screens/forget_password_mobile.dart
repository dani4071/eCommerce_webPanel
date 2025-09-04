import 'package:ecommerce_admin_panel/features/authentication/screens/forget_password/widgets/header_form.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class forgetPasswordScreenMobile extends StatelessWidget {
  const forgetPasswordScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: headerForm(),
        ),
      ),
    );
  }
}
