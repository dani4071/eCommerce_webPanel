import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/authentication/authentication_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../utils/exceptions/exceptions.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // Function to save User data to firebase
  Future<void> createUser(UserModel user) async
  {
    try {
      await _db.collection('Users').doc(user.id).set(user.toJson());
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on FormatException catch (_) {
      throw const danException().message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }


  // Function to fetch user details based on user ID
  Future<UserModel> fetchAdminDetails() async
  {
    try {
      final docSnapshot = await _db.collection('Users').doc(AuthenticationRepository.instance.authUser!.uid).get();
      return UserModel.fromSnapShot(docSnapshot);
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on FormatException catch (_) {
      throw const danException().message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }
}