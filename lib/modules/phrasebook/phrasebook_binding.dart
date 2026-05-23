import 'package:get/get.dart';

import 'phrasebook_controller.dart';

class PhrasebookBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PhrasebookController());
  }
}
