import 'package:get/get.dart';

import 'calendar_first_logic.dart';

class CalendarFirstBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CalendarFirstLogic());
  }
}