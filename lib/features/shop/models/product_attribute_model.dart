import 'package:flutter/material.dart';


class productAttributeModel {
  String? name;
  final List<String>? values;


  productAttributeModel({this.name, this.values});


  /// json format
  toJson() {
    return {'Name': name, 'Values': values};
  }


  /// Map json oriented document snapshot from firebase to model
  factory productAttributeModel.fromJson(Map<String, dynamic> document) {

    final data = document;


    if(data.isEmpty) return productAttributeModel();

    return productAttributeModel(
      name: data.containsKey('Name') ? data['Name'] : '',
      values: List<String>.from(data['Values']),
    );
  }
}