import 'package:get/get.dart';

import 'luck_details_logic.dart';

class LuckDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LuckDetailsLogic());
  }
}