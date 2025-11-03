import 'package:get/get.dart';

import 'calendar_second_logic.dart';

class CalendarSecondBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CalendarSecondLogic());
  }
}