import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {
  var images = RxList<String?>(List.filled(6, null));
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(int index) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        images[index] = image.path;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image: $e');
    }
  }

  void removeImage(int index) {
    images[index] = null;
  }

  // You can add logic here to save the profile data
  void saveProfile() {
    Get.back();
    Get.snackbar('Success', 'Profile updated successfully');
  }
}
