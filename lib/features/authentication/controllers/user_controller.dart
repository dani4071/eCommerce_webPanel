import 'package:ecommerce_admin_panel/common/widgets/loaders/snackbar.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/user/user_repository.dart';
import 'package:get/get.dart';


class UserController extends GetxController {
  static UserController get instance => Get.find();


  final _userRepo = UserRepository();

  // Fetch User details from the repository
  Future<UserModel> fetchUserDetails() async {
    try {
      final user = await _userRepo.fetchAdminDetails();
      return user;
    } catch (e) {
      danLoaders.errorSnackBar(title: 'Something went wrong.', message: e.toString());
      return UserModel.empty();
    }
  }

}