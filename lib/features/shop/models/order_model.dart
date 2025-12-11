import 'dart:math';

import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';

import '../../../utils/constants/enums.dart';

//
// class OrderModel {
//   final String? id;
//   final String? userID;
//   final String? docID;
//   double totalAmount;
//   OrderStatus status;
//   DateTime orderDate;
//   DateTime? deliveryDate;
//   final String paymentMethods;
//
//   OrderModel({
//     required this.id,
//     this.userID = '',
//     this.docID = '',
//     required this.totalAmount,
//     this.paymentMethods = 'Paypal',
//     required this.status,
//     required this.orderDate,
//     this.deliveryDate,
//   });
//
//   String get formattedOrderDate =>
//       danHelperFunction.getFormattedDate(orderDate);
//
//   String get formattedDeliveryDate => deliveryDate != null
//       ? danHelperFunction.getFormattedDate(deliveryDate!)
//       : '';
//
//   String get orderStatusText => status == OrderStatus.delivered
//       ? 'Delivered'
//       : status == OrderStatus.shipped
//       ? 'Shipment on the way'
//       : 'Processing';
//
//
//   // empty
//   static OrderModel empty() => OrderModel(id: '', totalAmount: 0, status: OrderStatus.pending, orderDate: DateTime.now());
//
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'userID': userID,
//       'status': status.toString(),
//       'totalAmount': totalAmount,
//       'orderDate': orderDate,
//     };
//   }
// }
//
//

import 'package:cloud_firestore/cloud_firestore.dart';

// import 'package:e_commerce_app/src/features/shop/model/cart_item_model.dart';
// import 'package:e_commerce_app/src/utils/contants/enums.dart';
// import 'package:e_commerce_app/src/utils/helpers/helper_functions.dart';
//
// import 'address_model.dart';
import 'address_model.dart';
import 'cart_item_model.dart';

class orderModel {
  final String id;
  final String docId;
  final String userId;
  OrderStatus status;
  final double totalAmount;
  final double shippingCost;
  final double taxCost;
  final DateTime orderDate;
  final String paymentMethod;
  final addressModel? shippingAddress;
  final addressModel? billingAddress;
  final DateTime? deliveryDate;
  final List<cartItemModel> items;
  final bool billingAddressSameAsShipping;

  orderModel({
    required this.id,
    this.userId = '',
    this.docId = '',
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.shippingCost,
    required this.taxCost,
    required this.orderDate,
    this.paymentMethod = 'Cash on Delivery',
    this.billingAddress,
    this.shippingAddress,
    this.deliveryDate,
    this.billingAddressSameAsShipping = true,
  });

  String get formattedOrderDate =>
      danHelperFunction.getFormattedDate(orderDate);

  String get formattedDeliveryDate => deliveryDate != null
      ? danHelperFunction.getFormattedDate(deliveryDate!)
      : '';

  String get orderStatusText => status == OrderStatus.delivered
      ? 'Delivered'
      : status == OrderStatus.shipped
      ? 'Shipment on the way'
      : 'Processing';


  static orderModel empty() => orderModel(
    id: '',
    items: [],
    orderDate: DateTime.now(),
    status: OrderStatus.pending,
    totalAmount: 0,
    shippingCost: 0,
    taxCost: 0,
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'status': status.toString(),
      'totalAmount': totalAmount,
      'shippingCost': shippingCost,
      'taxCost': taxCost,
      'orderDate': orderDate,
      'paymentMethod': paymentMethod,
      'billingAddress': billingAddress?.toJson(),
      'shippingAddress': billingAddress?.toJson(),
      'deliveryDate': deliveryDate,
      'billingAddressSameAsShipping': billingAddressSameAsShipping,
      //// the below takes each item and maps them into the cartModel ---------video 52----- 27:13
      'items': items.map((item) => item.toJson()).toList(),
      // convert cartModel to map
    };
  }

  factory orderModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;

    return orderModel(
      docId: snapshot.id,
      id: data.containsKey('id') ? data['id'] as String : '',
      userId: data.containsKey('userId') ? data['userId'] as String : '',
      status: data.containsKey('status') ? OrderStatus.values.firstWhere((e) => e.toString() == data['status']) : OrderStatus.pending,
      // Default status
      totalAmount: data.containsKey('totalAmount') ? data['totalAmount'] as double : 0.0,
      shippingCost: data.containsKey('shippingCost') ? (data['shippingCost'] as num).toDouble() : 0.0,
      taxCost: data.containsKey('taxCost') ? (data['taxCost'] as num).toDouble() : 0.0,
      orderDate: data.containsKey('orderDate') ? (data['orderDate'] as Timestamp).toDate() : DateTime.now(),
      // Default to current time
      paymentMethod: data.containsKey('paymentMethod') ? data['paymentMethod'] as String : '',
      billingAddressSameAsShipping: data.containsKey('billingAddressSameAsShipping') ? data['billingAddressSameAsShipping'] as bool : true,
      // billingAddress: data.containsKey('billingAddress') ? addressModel.fromMap(data['billingAddress'] as Map<String, dynamic>) : addressModel.empty(),
      billingAddress: data.containsKey('address') ? addressModel.fromMap(data['address'] as Map<String, dynamic>) : addressModel.empty(),
      shippingAddress: data.containsKey('shippingAddress') ? addressModel.fromMap(data['shippingAddress'] as Map<String, dynamic>) : addressModel.empty(),
      deliveryDate: data.containsKey('deliveryDate') && data['deliveryDate'] != null ? (data['deliveryDate'] as Timestamp).toDate() : null,
      items: data.containsKey('items') ? (data['items'] as List<dynamic>).map((itemData) => cartItemModel.fromJson(itemData as Map<String, dynamic>)).toList() : [],
    );
  }
}
