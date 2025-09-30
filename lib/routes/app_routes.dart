import 'package:ecommerce_admin_panel/features/media/screens/media/media.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/categories.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/create_category.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/edit_category.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/dashboard.dart';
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
    GetPage(name: danRoutes.dashboard, page: ()=> dashboardScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.media, page: ()=> mediaScreen(), middlewares: [danRouteMiddleware()]),


    // Categories
    GetPage(name: danRoutes.categories, page: ()=> categoryScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.createCategory, page: ()=> createCategoryScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.editCategory, page: ()=> editCategoryScreen(), middlewares: [danRouteMiddleware()]),
  ];
}