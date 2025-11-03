import 'package:get/get.dart';

import 'calendar_third_logic.dart';

class CalendarThirdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CalendarThirdLogic());
  }
}