import 'dart:async';
import 'package:lunar/lunar.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarSecondLogic extends GetxController {

  Timer? _timer;

  var calendarFormat = (CalendarFormat.month).obs;
  var currentDate = (DateTime.now()).obs;
  var currentDateString = ''.obs;
  var whichWeekStr = ''.obs;
  var weekDayStr = ''.obs;
  var lunarYMDHStr = ''.obs;
  var lunarHourNameStr = ''.obs;
  var yiStr = ''.obs;
  var jiStr = ''.obs;
  var pengZuStr = ''.obs;
  var taiShengStr = ''.obs;

  void startTimer() {
    stopTimer();
    getDate();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      getDate();
    });
  }

  void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void getDate() {
    currentDateString.value = DateFormat('MM/dd/yyyy').format(currentDate.value);
    whichWeekStr.value = 'Week ${calculateWeekNumber(currentDate.value)}';
    weekDayStr.value = DateFormat('EEEE').format(currentDate.value);
    Lunar lunar = Lunar.fromDate(currentDate.value);
    lunarYMDHStr.value = '${lunar.getYearInGanZhiExact()}${lunar.getMonthInGanZhiExact()}${lunar.getDayInGanZhiExact()}${lunar.getTimeInGanZhi()}';
    lunarHourNameStr.value = lunar.getTimeInGanZhi();
    yiStr.value = lunar.getDayYi().join(' ');
    jiStr.value = lunar.getDayJi().join(' ');
    pengZuStr.value = lunar.getPengZuGan() + lunar.getPengZuZhi();
    taiShengStr.value = lunar.getDayPositionTai();
  }

  int calculateWeekNumber(DateTime date) {
    DateTime firstDay = DateTime(date.year, 1, 1);
    int days = date.difference(firstDay).inDays;
    int firstDayWeekday = firstDay.weekday;
    int weekNumber = ((days + firstDayWeekday - 1) / 7).ceil() + 1;
    return weekNumber;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    startTimer();
    super.onInit();
  }

}
