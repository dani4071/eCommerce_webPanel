import 'package:ecommerce_admin_panel/features/authentication/screens/reset_password/widget/reset_password_widget.dart';
import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';


class resetPasswordScreenMobile extends StatelessWidget {
  const resetPasswordScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(danSizes.defaultSpace),
          child: resetPasswordWidget(),
        ),
      ),
    );
  }
}
