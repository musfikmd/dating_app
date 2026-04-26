import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoController extends GetxController {
  final dobController = TextEditingController();
  var selectedReligion = 'Chose your religion'.obs;

  void updateReligion(String religion) {
    selectedReligion.value = religion;
  }

  @override
  void onClose() {
    dobController.dispose();
    super.onClose();
  }
}
