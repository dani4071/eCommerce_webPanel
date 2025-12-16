import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/data/model/user_model.dart';
import 'package:ecommerce_admin_panel/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/order_model.dart';
import 'package:ecommerce_admin_panel/features/shop/models/user_model.dart';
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

  // Function to fetch user details based on user id
  Future<UserModel> fetchUserDetails(String id) async
  // Future<UserModel> fetchUserDetails() async
  {
    try {
      // final documentSnapshot = await _db.collection('Users').doc(id).get();
      final documentSnapshot = await _db.collection('Users').doc('1DStpe9fHyROGjGyEu5gUwp3zvB3').get();
      if (documentSnapshot.exists) {
        return UserModel.fromSnapShot(documentSnapshot);
      } else {
        return UserModel.empty();
      }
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
  Future<List<UserModel>> getAllUsers() async
  {
    try {
      final querySnapshot = await _db.collection('Users').orderBy('FirstName').get();
      return querySnapshot.docs.map((doc) => UserModel.fromSnapShot(doc)).toList();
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
  Future<List<orderModel>> fetchUserOrders(String userId) async
  {
    try {
      final documentSnapshot = await _db.collection('Orders').where('userId', isEqualTo: userId).get();
      return documentSnapshot.docs.map((doc) => orderModel.fromSnapshot(doc)).toList();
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


  // Function  to update user data in Firestore
  Future<void> updateUserDetails(UserModel updateUser) async
  {
    try {
      await _db.collection('Users').doc(updateUser.id).update(updateUser.toJson());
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

  // Update any field in specific user collection
  Future<void> updateSingleField(Map<String, dynamic> json) async
  {
    try {
      await _db.collection('Users').doc(AuthenticationRepository.instance.authUser!.uid).update(json);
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

  // Delete User Data
  Future<void> deleteUser(String id) async
  {
    try {
      await _db.collection('Users').doc(id).delete();
    } on FirebaseAuthException catch (e) {
      throw danException(e.code).message;
    } on PlatformException catch (e) {
      throw danException(e.code).message;
    } catch (e) {
      throw "Something went wrong. please try again 5";
    }
  }
}