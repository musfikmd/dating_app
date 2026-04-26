import 'package:get/get.dart';
import '../../../core/route/app_route.dart';

class HomeController extends GetxController {
  // Reactive list to store favorite profile indices
  var favoriteIndices = <int>[].obs;

  void startSeeking() {
    Get.toNamed(AppRoutes.datelist);
  }

  void toggleFavorite(int index) {
    if (favoriteIndices.contains(index)) {
      favoriteIndices.remove(index);
    } else {
      favoriteIndices.add(index);
    }
  }

  bool isFavorite(int index) {
    return favoriteIndices.contains(index);
  }
}
