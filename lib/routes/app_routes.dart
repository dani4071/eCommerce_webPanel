import 'package:ecommerce_admin_panel/features/authentication/screens/dashboard_desktop.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/forget_password/forget_password.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/login/login.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/reset_password/reset_password.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/routes/routes_middleware.dart';
import 'package:get/get.dart';

class danAppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: danRoutes.login, page: ()=> loginScreen()),
    GetPage(name: danRoutes.forgetPassword, page: ()=> forgetPasswordScreen()),
    GetPage(name: danRoutes.resetPassword, page: ()=> resetPasswordScreen()),
    GetPage(name: danRoutes.dashboard, page: ()=> dashboardDesktopScreen(), middlewares: [danRouteMiddleware()]),
  ];
}