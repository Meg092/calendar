import 'package:chinese_calendar/pages/calendar_first/calendar_first_logic.dart';
import 'package:chinese_calendar/pages/calendar_second/calendar_second_logic.dart';
import 'package:chinese_calendar/pages/calendar_third/calendar_third_logic.dart';
import 'package:get/get.dart';

import 'calendar_tab_logic.dart';

class CalendarTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CalendarTabLogic());
    Get.lazyPut(() => CalendarFirstLogic());
    Get.lazyPut(() => CalendarSecondLogic());
    Get.lazyPut(() => CalendarThirdLogic());
  }
}