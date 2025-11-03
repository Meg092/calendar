import 'dart:async';

import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lunar/lunar.dart';

class CalendarFirstLogic extends GetxController {
  Timer? _timer;

  DateTime nowTime = DateTime.now();
  Lunar lunarTime = Lunar.fromDate(DateTime.now());

  var topYMStr = ''.obs;
  var topDayStr = ''.obs;
  var lunarYMDStr = ''.obs;
  var lunarYearStr = ''.obs;
  var jieqiStr = ''.obs;
  var weekStr = ''.obs;
  var heidaoStr = ''.obs;
  var dayYiStr = ''.obs;
  var dayChongStr = ''.obs;
  var dayJiStr = ''.obs;
  var xiStr = ''.obs;
  var caiStr = ''.obs;
  var guiStr = ''.obs;
  var shengStr = ''.obs;
  var dayTianGanStr = ''.obs;
  var dayDizhiStr = ''.obs;
  var dayNayingStr = ''.obs;
  var day28XiuStr = ''.obs;
  var day12ShengStr = ''.obs;
  var dayTaiShengStr = ''.obs;
  var dayPengZuStr = ''.obs;
  var dayShengXiaoStr = ''.obs;
  var wuhouStr = ''.obs;
  var lunarHourNameStr = ''.obs;
  var lunarHourMinuteStr = ''.obs;

  void startTimer() {
    getDate();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      getDate();
    });
  }

  void getDate() {
    lunarTime = Lunar.fromDate(nowTime);
    topYMStr.value = DateFormat('MM/yyyy').format(nowTime);
    topDayStr.value = DateFormat('dd').format(nowTime);
    lunarYMDStr.value = '${lunarTime.getDayInGanZhi()}/${lunarTime.getMonthInGanZhi()}';
    lunarYearStr.value = lunarTime.getYearInGanZhiExact();
    final currentJie = lunarTime.getCurrentJie();
    if (currentJie != null) {
      jieqiStr.value = currentJie.getName();
    } else {
      final nextJieSolar = lunarTime.getNextJie().getSolar();
      final nextJieName = lunarTime.getNextJie().getName();
      final diff = DateTime(nextJieSolar.getYear(), nextJieSolar.getMonth(),
              nextJieSolar.getDay())
          .difference(nowTime)
          .inDays;
      jieqiStr.value = '$diff days $nextJieName';
    }
    weekStr.value = lunarTime.getWeekInChinese();
    heidaoStr.value = lunarTime.getShou();
    dayYiStr.value = lunarTime.getDayYi().join(' ');
    dayChongStr.value = lunarTime.getDayChongGan() +
        lunarTime.getDayChong() +
        lunarTime.getDayChongShengXiao();
    dayJiStr.value = lunarTime.getDayJi().join(' ');
    xiStr.value = lunarTime.getDayPositionXiDesc();
    caiStr.value = lunarTime.getDayPositionCaiDesc();
    guiStr.value = lunarTime.getDayPositionYangGuiDesc();
    shengStr.value = lunarTime.getDayPositionFuDesc();
    dayTianGanStr.value = lunarTime.getDayGanExact();
    dayDizhiStr.value = lunarTime.getDayZhiExact();
    dayNayingStr.value = lunarTime.getDayNaYin();
    day28XiuStr.value = lunarTime.getXiu();
    day12ShengStr.value = lunarTime.getDayTianShen();
    dayTaiShengStr.value = lunarTime.getDayPositionTai();
    dayPengZuStr.value = lunarTime.getPengZuGan() + lunarTime.getPengZuZhi();
    dayShengXiaoStr.value = lunarTime.getDayShengXiao();
    wuhouStr.value = lunarTime.getWuHou();
    lunarHourNameStr.value = lunarTime.getTimeInGanZhi();
    final getTimes = lunarTime.getTimes();

    for (var i = 0; i < getTimes.length; i++) {
      final huangliTime = getTimes[i];
      if (huangliTime.getGanZhi() == lunarHourNameStr.value) {
        lunarHourMinuteStr.value =
            '${huangliTime.getMinHm()}~${huangliTime.getMaxHm()}';
        break;
      }
    }

  }

  void selectDate() {
    DatePicker.showDatePicker(Get.context!, onConfirm: (date, list) {
      nowTime = date;
      _timer?.cancel();
      startTimer();
    });
  }

  @override
  void onInit() {
    // TODO: implement onInit

    startTimer();
    super.onInit();
  }
}
