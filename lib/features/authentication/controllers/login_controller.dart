import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce_admin_panel/data/repositories/settings/settings_repository.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:ecommerce_admin_panel/features/authentication/controllers/user_controller.dart';
import 'package:ecommerce_admin_panel/features/personalization/models/setting_model.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/constants/enums.dart';
import 'package:ecommerce_admin_panel/utils/constants/image_strings.dart';
import 'package:ecommerce_admin_panel/utils/constants/text_strings.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class loginController extends GetxController {
  static loginController get instance => Get.find();

  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final localStorage = GetStorage();

  final email = TextEditingController();
  final password = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();


  @override
  void onInit() {
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
    super.onInit();
  }



  // Handle email and password sign-in process
  Future<void> emailAndPasswordSignIn() async
  {

    try {
      danFullScreenLoader.openLoadingDialog(
        'Registering Admin Account...',
        danImage.loadingAnimation,
      );

      // check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        danFullScreenLoader.stopLoading();
        return;
      }

      if(!loginFormKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }


      if(rememberMe.value) {
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      // login the user using email and password
      await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      // fetch the user data
      final user = await UserController.instance.fetchUserDetails();

      danFullScreenLoader.stopLoading();


      if(user.role != AppRole.admin) {
        await AuthenticationRepository.instance.logoutUser();
        danLoaders.errorSnackBar(title: 'Not Authorized', message: 'You are not authorized or do not have access. Contact Admin');
      } else {
        // Redirect
        AuthenticationRepository.instance.screenRedirect();
      }
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh snap', message: e.toString());
    }
    // Start Loading

  }




  // To register admin
  Future<void> registerAdmin() async
  {
    try {
      // Start Loading
      danFullScreenLoader.openLoadingDialog(
        'Registering Admin Account...',
        danImage.loadingAnimation,
      );

      // check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        danFullScreenLoader.stopLoading();
        return;
      }

      // register user using email and password authentication
      await AuthenticationRepository.instance.registerWithEmailAndPassword(
        danTexts.adminEmail,
        danTexts.adminPassword,
      );

      // create admin record in the firebase
      final userRepository = Get.put(UserRepository());
      await userRepository.createUser(
        UserModel(
          id: AuthenticationRepository.instance.authUser!.uid,
          firstName: 'CWdan',
          lastName: 'Admin',
          email: danTexts.adminEmail,
          role: AppRole.admin,
          createAt: DateTime.now(),
        ),
      );

      // create settings record in the firebase
      final settingsRepositoryy = Get.put(settingsRepository());
      await settingsRepositoryy.registerSettings(settingsModel(appLogo: '', appName: 'My App', taxRate: 0, shippingCost: 0));

      // Remove Loader
      danFullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      danFullScreenLoader.stopLoading();
      danLoaders.errorSnackBar(title: 'Oh snap', message: e.toString());
    }
  }
}
