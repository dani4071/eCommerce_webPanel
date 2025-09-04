import 'package:ecommerce_admin_panel/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import '../widgets/login_form.dart';
import '../widgets/login_header.dart';


class loginScreenMobile extends StatelessWidget {
  const loginScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(
            danSizes.defaultSpace,
          ),
          child: Column(
            children: [
              // Header
              danLoginHeader(),


              // login form
              danLoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}
