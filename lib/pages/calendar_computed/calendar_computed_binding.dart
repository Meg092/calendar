import 'package:get/get.dart';

import 'calendar_computed_logic.dart';

class CalendarComputedBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      CalendarComputedLogic(),
      permanent: true,
    );
  }
}
