import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/utils/validator/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../controllers/login_controller.dart';

class danLoginForm extends StatelessWidget {
  const danLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(loginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: danSizes.spacebtwItems),
        child: Column(
          children: [
            // Email
            TextFormField(
              controller: controller.email,
              validator: danValidator.validateEmail,
              decoration: InputDecoration(
                labelText: danTexts.email,
                prefixIcon: Icon(Iconsax.direct_right),
              ),
            ),

            SizedBox(height: danSizes.spacebtwInputFields),

            Obx(
              ()=> TextFormField(
                controller: controller.password,
                obscureText: controller.hidePassword.value,
                validator: (value) => danValidator.validateEmptyText('Password', value),
                decoration: InputDecoration(
                  labelText: danTexts.password,
                  prefixIcon: Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                    icon: Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
                  ),
                ),
              ),
            ),

            SizedBox(height: danSizes.spacebtwInputFields / 2),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Remember me
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(()=> Checkbox(value: controller.rememberMe.value, onChanged: (value) => controller.rememberMe.value = value!)),
                    Text(danTexts.rememberMe),
                  ],
                ),

                // forget password
                TextButton(
                  onPressed: () => Get.toNamed(danRoutes.forgetPassword),
                  child: Text(danTexts.forgotPassword),
                ),

                /// Here you can find the link URL difference
                // TextButton(
                //   onPressed: () => Get.to(forgetPasswordScreen()),
                //   child: Text(danTexts.forgotPassword),
                // ),
              ],
            ),

            SizedBox(height: danSizes.spacebtwsections),

            // Sign in button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.emailAndPasswordSignIn(),
                //onPressed: () => controller.registerAdmin(),
                child: Text(danTexts.signIn),
                //child: Text('Register Admin'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
