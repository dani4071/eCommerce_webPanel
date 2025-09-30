import 'package:ecommerce_admin_panel/app.dart';
import 'package:ecommerce_admin_panel/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:url_strategy/url_strategy.dart';
import 'data/repositories/authentication/authentication_repository.dart';

Future<void> main() async {

   /// TODO: Try to build all your apps using models, i understand models now, go back and understand it if you're confused

  // Ensure  that widgets are initialized
  WidgetsFlutterBinding.ensureInitialized();


  // initialize  Getx local storage


  // Remove # sign from url
  setPathUrlStrategy();


  // Initialize firebase & Authentication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
      .then((_) => Get.put(AuthenticationRepository()));

  
  // Main app starts here...
  runApp(const App());
}



