import 'package:ecommerce_admin_panel/features/media/screens/media/media.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/create_banner/create_banner.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/banner/edit_banner/edit_banner.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/brands/edit_brand/edit_brands.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/all_categories/categories.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/create_category/create_category.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/category/edit_category/edit_category.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/dashboard/dashboard.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/forget_password/forget_password.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/login/login.dart';
import 'package:ecommerce_admin_panel/features/authentication/screens/reset_password/reset_password.dart';
import 'package:ecommerce_admin_panel/features/shop/screens/product/all_products/products.dart';
import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:ecommerce_admin_panel/routes/routes_middleware.dart';
import 'package:get/get.dart';

import '../features/personalization/screens/profile/profile.dart';
import '../features/personalization/screens/settings/settings.dart';
import '../features/shop/screens/banner/all_banners/banners.dart';
import '../features/shop/screens/brands/all_brands/brands.dart';
import '../features/shop/screens/brands/create_brand/create_brands.dart';
import '../features/shop/screens/customers/all_customers/customers.dart';
import '../features/shop/screens/customers/customer_details/customer.dart';
import '../features/shop/screens/oders/all_orders/orders.dart';
import '../features/shop/screens/oders/orders_details/order_details.dart';
import '../features/shop/screens/product/create_product/create_product.dart';
import '../features/shop/screens/product/edit_product/edit_product.dart';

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

    // Brands
    GetPage(name: danRoutes.brands, page: ()=> brandsScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.createBrand, page: ()=> createBrandsScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.editBrand, page: ()=> editBrandScreen(), middlewares: [danRouteMiddleware()]),
    
    
    // Banners
    GetPage(name: danRoutes.banners, page: ()=> bannersScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.createBanner, page: ()=> createBannerScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.editBanner, page: ()=> editBannerScreen(), middlewares: [danRouteMiddleware()]),


    // Products
    GetPage(name: danRoutes.products, page: ()=> productsScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.createProducts, page: ()=> createProductScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.editProducts, page: ()=> editProductScreen(), middlewares: [danRouteMiddleware()]),



    // Customers
    GetPage(name: danRoutes.customers, page: ()=> customersScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.customerDetails, page: ()=> customerDetailsScreen(), middlewares: [danRouteMiddleware()]),


    // Orders
    GetPage(name: danRoutes.orders, page: ()=> orderScreens(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.orderDetails, page: ()=> orderDetailsScreen(), middlewares: [danRouteMiddleware()]),

    //
    GetPage(name: danRoutes.settings, page: ()=> settingsScreen(), middlewares: [danRouteMiddleware()]),
    GetPage(name: danRoutes.profile, page: ()=> profileScreen(), middlewares: [danRouteMiddleware()]),
  ];
}