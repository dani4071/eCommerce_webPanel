import 'package:ecommerce_admin_panel/routes/routes.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../utils/exceptions/exceptions.dart';

class AuthenticationRepository extends GetxController{
  static AuthenticationRepository get instance => Get.find();

  // Firebase Auth instance
  final _auth = FirebaseAuth.instance;


  // Get Authenticated User Data
  User? get authUser => _auth.currentUser;


  // Get isAuthenticated User
  bool get isAuthenticated => _auth.currentUser != null;

  @override
  void onReady() {
    _auth.setPersistence(Persistence.LOCAL);
  }

  // function to detemine the relevant screen and redirect accordingly
  void screenRedirect() async {
    final user = _auth.currentUser;


    // if the user is looged in
    if(user != null) {
      // Navigate to the home
      Get.offAllNamed(danRoutes.dashboard);
    } else {
      Get.offAllNamed(danRoutes.login);
    }
  }


  /// Admin Registration & Login | Role based Authentication | Flutter Firebase Authentication video 12:10

  // Login
  Future<UserCredential> loginWithEmailAndPassword(String email, String password) async
  {
    try {
      return await _auth.signInWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on FirebaseException catch (e) {
      throw danException(e.code).message;
    } on FormatException catch (_) {
      throw const danException().message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }

  // Register
  Future<UserCredential> registerWithEmailAndPassword(String email, String password) async
  {
    try {
      return await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on FirebaseException catch (e) {
      throw danException(e.code).message;
    } on FormatException catch (_) {
      throw const danException().message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }

  // logout
  Future<void> logoutUser() async
  {
    try {
      await _auth.signOut();
      Get.offAllNamed(danRoutes.login);
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on FirebaseException catch (e) {
      throw danException(e.code).message;
    } on FormatException catch (_) {
      throw danException().message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }
  
}