import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:ecommerce_admin_panel/features/media/controllers/media_controller.dart';
import 'package:ecommerce_admin_panel/features/personalization/models/setting_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/image_model.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/customers/customer_details/widgets/shipping_address.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:ecommerce_admin_panel/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/settings/settings_repository.dart';


class userController extends GetxController {
  static userController get instance => Get.find();


  // observable variables
  RxBool loading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;

  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();


  // Dependencies
  final userRepository = Get.put(UserRepository());

  @override
  void onInit() {
    // fetch setting details on controller initialization
    fetchUserDetails();
    super.onInit();
  }

  // fetches settings details from the repository
  Future<UserModel> fetchUserDetails() async
  {
    try {
      loading.value = true;
      final user = await userRepository.fetchUserDetails('dummy');
      this.user.value = user;
      loading.value = false;


      return user;
    } catch (e) {
      danLoaders.errorSnackBar(title: 'something went wrong.', message: e.toString());
      return UserModel.empty();
    }
  }


  void updateProfilePicture() async
  {
    try {
      loading.value = true;
      final controller = Get.put(mediaController());
      List<ImageModel>? selectedImages = await controller.selectedImageFromMedia();

      // Handle the selected image
      if(selectedImages != null && selectedImages.isNotEmpty) {
        // set the selected image to the main image or perform any other action
        ImageModel selectedImage = selectedImages.first;


        // update profile in firebase
        await userRepository.updateSingleField({'ProfilePicture': selectedImage.url});


        // update the main image using the selectedImage
        user.value.profilePicture = selectedImage.url;
        user.refresh();

        danLoaders.successSnackBar(title: 'Congratulations', message: 'App Logo has been updated.');
      }
      loading.value = false;
    } catch (e){
      loading.value = false;
      danLoaders.errorSnackBar(title: 'Oh snap', message: e.toString());
    }
  }


  void updateUserInformation() async
  {
    try {
      loading.value = true;

      /// check internet connectivity
      // final isConnected = await NetworkManager.instance.isConnected();
      // if (!isConnected) {
      //   danFullScreenLoader.stopLoading();
      //   return;
      // }

      // Form validation
      if (!formKey.currentState!.validate()) {
        danFullScreenLoader.stopLoading();
        return;
      }

      user.value.firstName = firstNameController.text.trim();
      user.value.lastName = lastNameController.text.trim();
      user.value.phoneNumber = phoneController.text.trim();

      await userRepository.updateUserDetails(user.value);
      user.refresh();

      loading.value = false;
      danLoaders.successSnackBar(title: 'Congratulations', message: 'App settings has been updated.');
    } catch (e) {
      loading.value;
      danLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

}