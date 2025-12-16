import 'package:ecommerce_admin_panel/features/authentication/controllers/user_controller.dart';
import 'package:ecommerce_admin_panel/features/personalization/controllers/settings_controller.dart';
import 'package:ecommerce_admin_panel/utils/Network/network_manager.dart';
import 'package:get/get.dart';


class GeneralBindings extends Bindings {

  @override
  void dependencies() {
    /// -- core
    Get.lazyPut(()=> NetworkManager(), fenix: true);
    Get.lazyPut(()=> UserController(), fenix: true);
    Get.lazyPut(()=> settingsController(), fenix: true);
  }
}