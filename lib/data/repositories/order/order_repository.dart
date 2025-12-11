import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../features/shop/models/order_model.dart';


class orderRepository extends GetxController {
  static orderRepository get instance => Get.find();


  final FirebaseFirestore _db = FirebaseFirestore.instance;


  // get all orders related to the current user
  Future<List<orderModel>> getAllOrders() async
  {
    try {
      final result = await _db.collection('Orders').orderBy('orderDate', descending: true).get();
      return result.docs.map((documentSnapshot) => orderModel.fromSnapshot(documentSnapshot)).toList();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:3a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:3b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:3c';
    } catch (e) {
      throw 'Something went wrong category 1:3d';
    }
  }

  // store a new user order
  Future<void> addOrder(orderModel order) async
  {
    try {
      await _db.collection('Orders').add(order.toJson());
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:3a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:3b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:3c';
    } catch (e) {
      throw 'Something went wrong category 1:3d';
    }
  }

  // update a specific value od an order instance
  Future<void> updateOrderSpecificValue(String orderId, Map<String, dynamic> data) async
  {
    try {
      await _db.collection('Orders').doc(orderId).update(data);
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:3a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:3b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:3c';
    } catch (e) {
      throw 'Something went wrong category 1:3d';
    }
  }


  Future<void> deleteOrder(String orderId) async
  {
    try {
      await _db.collection('Orders').doc(orderId).delete();
    } on FirebaseException catch (e) {
      throw 'Something went wrong category 1:3a';
    } on FormatException catch (_) {
      throw 'Something went wrong category 1:3b';
    } on PlatformException catch (e) {
      throw 'Something went wrong category 1:3c';
    } catch (e) {
      throw 'Something went wrong category 1:3d';
    }
  }
}