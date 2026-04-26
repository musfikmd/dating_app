import 'package:get/get.dart';

class ProfileTypeController extends GetxController {
  var selectedType = 'Attractive'.obs; // Default selection

  void selectType(String type) {
    selectedType.value = type;
  }
}
