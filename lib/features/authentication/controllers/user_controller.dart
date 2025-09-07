import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:get/get.dart';


class UserController extends GetxController {
  static UserController get instance => Get.find();


  RxBool isLoading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;



  final _userRepo = UserRepository();


  @override
  void onInit() {
    fetchUserDetails();
    super.onInit();
  }


  // Fetch User details from the repository
  Future<UserModel> fetchUserDetails() async {
    try {
      isLoading.value = true;
      final user = await _userRepo.fetchAdminDetails();
      this.user.value = user;
      isLoading.value = false;
      return user;
    } catch (e) {
      isLoading.value = false;
      danLoaders.errorSnackBar(title: 'Something went wrong.', message: e.toString());
      return UserModel.empty();
    }
  }

}