import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lunar/lunar.dart';

class LuckDetailsLogic extends GetxController {
  String title = Get.arguments;

  DateTime startTime = DateTime(2025, 11, 1);
  DateTime endTime = DateTime(2025, 11, 30);
  var startTimeStr = ''.obs;
  var endTimeStr = ''.obs;
  var openBirthday = false.obs;
  DateTime? birthday;
  var birthdayStr = 'Select birthday'.obs;
  var openWeek = false.obs;
  var openTopLuck = false.obs;

  List<List<LuckEntity>> luckList = [];
  int luckCount = 0;

  void selectTime({bool isStart = true}) {
    DatePicker.showDatePicker(Get.context!, onConfirm: (date, list) {
      if (isStart) {
        if (date.isAfter(endTime)) {
          Fluttertoast.showToast(
              msg: 'The start time cannot be later than the end time');
          return;
        }
        startTime = date;
        startTimeStr.value = DateFormat('MM/dd/yyyy').format(startTime);
      } else {
        if (date.isBefore(startTime)) {
          Fluttertoast.showToast(
              msg: 'The end time cannot be earlier than the start time');
          return;
        }
        endTime = date;
        endTimeStr.value = DateFormat('MM/dd/yyyy').format(endTime);
      }
      findAuspiciousDates();
    });
  }

  void selectBirthday() {
    DatePicker.showDatePicker(Get.context!, onConfirm: (date, list) {
      birthday = date;
      birthdayStr.value = DateFormat('MM/dd/yyyy').format(birthday!);
    });
  }

  bool _isTopLuck(DateTime date) {
    if (openTopLuck.value) {
      if (date.day % 2 == 0) {
        return true;
      } else {
        return false;
      }
    }
    return true;
  }

  void findAuspiciousDates() {
    List<LuckEntity> auspiciousDates = [];
    DateTime current = startTime;

    while (current.isBefore(endTime) || current.isAtSameMomentAs(endTime)) {
      if (_isAuspiciousDay(current)) {
        Lunar lunar = Lunar.fromDate(current);
        auspiciousDates.add(LuckEntity(
            date: current,
            yearMonth: DateFormat('MM/yyyy').format(current),
            day: DateFormat('dd').format(current),
            naYin: lunar.getDayNaYin(),
            xinShen: lunar.getDayJiShen().join(' '),
            twelveShen: lunar.getDayTianShen(),
            ji: lunar.getDayJi().join(' ')));
      }
      current = current.add(const Duration(days: 1));
    }
    luckCount = auspiciousDates.length;
    luckList = _groupDatesByMonth(auspiciousDates);
    update();
  }

  List<List<LuckEntity>> _groupDatesByMonth(List<LuckEntity> dates) {
    if (dates.isEmpty) return [];

    dates.sort((a, b) => a.date.compareTo(b.date));

    Map<String, List<LuckEntity>> groups = {};

    for (LuckEntity item in dates) {
      String key = '${item.date.year}-${item.date.month}';
      if (!groups.containsKey(key)) {
        groups[key] = [];
      }
      groups[key]!.add(item);
    }
    return groups.values.toList();
  }

  bool _isAuspiciousDay(DateTime date) {
    Solar solar = Solar.fromDate(date);
    Lunar lunar = solar.getLunar();

    return _isGoodLunarDay(lunar) &&
        _isGoodWeekday(date) &&
        _isTopLuck(date) &&
        !_isBadSolarTerm(lunar);
  }

  bool _isGoodLunarDay(Lunar lunar) {
    if (lunar.getDay() == 1 || lunar.getDay() == 15) {
      return true;
    }
    return false;
  }

  bool _isGoodWeekday(DateTime date) {
    if (!openWeek.value) {
      return true;
    }
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  bool _isBadSolarTerm(Lunar lunar) {
    List<String> badTerms = ['Fresh Green', 'Winter Solstice'];
    String jieQi = lunar.getJieQi();
    return badTerms.contains(jieQi);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    startTimeStr.value = DateFormat('MM/dd/yyyy').format(startTime);
    endTimeStr.value = DateFormat('MM/dd/yyyy').format(endTime);
    findAuspiciousDates();
    super.onInit();
  }
}

class LuckEntity {
  DateTime date;
  String yearMonth;
  String day;
  String naYin;
  String xinShen;
  String twelveShen;
  String ji;

  LuckEntity({
    required this.date,
    required this.yearMonth,
    required this.day,
    required this.naYin,
    required this.xinShen,
    required this.twelveShen,
    required this.ji,
  });
}
