import 'package:get/get.dart';

import 'luck_list_logic.dart';

class LuckListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LuckListLogic());
  }
}