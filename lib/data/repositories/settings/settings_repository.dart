import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_admin_panel/features/personalization/models/setting_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

// Repository class for settings-related operations
class settingsRepository extends GetxController{
  static settingsRepository get instance => Get.find();


  final FirebaseFirestore _db = FirebaseFirestore.instance;


  // Functions to save settings data to Firestore
  Future<void> registerSettings(settingsModel setting) async
  {
    try {
      await _db.collection('settings').doc('GLOBAL_SETTINGS').set(setting.toJson());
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

  // Function to fetch settings details based on setting ID
  Future<settingsModel> getSettings() async
  {
    try {
      final querySnapshot = await _db.collection('settings').doc('GLOBAL_SETTINGS').get();
      return settingsModel.fromSnapShot(querySnapshot);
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


  Future<void> updateSettingDetails(settingsModel updatedSetting) async
  {
    try {
      await _db.collection('settings').doc('GLOBAL_SETTINGS').update(updatedSetting.toJson());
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


  Future<void> updateSingleField(Map<String, dynamic> json) async
  {
    try {
      await _db.collection('settings').doc('GLOBAL_SETTINGS').update(json);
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