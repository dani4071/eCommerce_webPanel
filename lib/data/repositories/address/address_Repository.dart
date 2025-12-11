import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce_admin_panel/features/shop/models/address_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class addressRepository extends GetxController {

  static addressRepository get instance => Get.find();


  final _db = FirebaseFirestore.instance;

  // fetch user addresses from firebase based on userId
  Future<List<addressModel>> fetchUserAddress(String userId) async
  {
    try {
      // query Firestore collection to get user address
      final result = await _db.collection('Users').doc(userId).collection('Address').get();
      // convert Firestore document snapshot to addressModel objects
      return result.docs.map((documentSnapshot) => addressModel.fromDocumentSnapshot(documentSnapshot)).toList();
    } catch (e) {
      // throw an error if fetching addresses fails
      throw 'Something went wrong while fetching address information. Try again later';
    }
  }


  // Update the selectedAddress field for a specific address
  Future<void> updateSelectedField(String addressId, bool selected) async
  {
    try {
      // Get the current user's ID
      final userId = AuthenticationRepository.instance.authUser!.uid;
      // update the selected field for the specified address in firestore
      await _db.collection('Users').doc(userId).collection('Address').doc(addressId).update({'SelectedAddress': selected});
    } catch (e) {
      // throw an error if updating address selection fails
      throw 'Something went wrong while fetching address information. Try again later';
    }
  }


  // Add a new address to firestore
  Future<String> addAddress(addressModel address) async
  {
    try {
      // Get the current user's ID
      final userId = AuthenticationRepository.instance.authUser!.uid;
      // Add the address to the user's collection in firestore
      final currentAddress = await _db.collection('Users').doc(userId).collection('Address').add(address.toJson());
      // Return the ID of the newly added address
      return currentAddress.id;

    } catch (e) {
      // throw an error if updating address selection fails
      throw 'Something went wrong while fetching address information. Try again later';
    }
  }

}