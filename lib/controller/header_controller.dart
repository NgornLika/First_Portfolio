import 'package:get/get.dart';

class HeaderController extends GetxController {
  var selectedIndex = 0.obs;

  void select(int index) {
    selectedIndex.value = index;
  }
}

final headerController = Get.put(HeaderController());
