import 'package:ecommerce_admin_panel/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../utils/constants/enums.dart';

class OrderModel {
  final String? id;
  final String? userID;
  final String? docID;
  int totalAmount;
  OrderStatus status;
  DateTime orderDate;
  DateTime? deliveryDate;
  final String paymentMethods;

  OrderModel({
    required this.id,
    this.userID = '',
    this.docID = '',
    required this.totalAmount,
    this.paymentMethods = 'Paypal',
    required this.status,
    required this.orderDate,
    this.deliveryDate,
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


  // empty
  static OrderModel empty() => OrderModel(id: '', totalAmount: 0, status: OrderStatus.pending, orderDate: DateTime.now());


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userID': userID,
      'status': status.toString(),
      'totalAmount': totalAmount,
      'orderDate': orderDate,
    };
  }
}



