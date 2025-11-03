import 'package:chinese_calendar/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:table_calendar/table_calendar.dart';

import 'calendar_second_logic.dart';

class CalendarSecondPage extends GetView<CalendarSecondLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perpetual calendar'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: <Widget>[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: Obx(() {
                    return TableCalendar(
                      firstDay: DateTime.utc(2010, 10, 16),
                      lastDay: DateTime.utc(2030, 3, 14),
                      focusedDay: DateTime.now(),
                      calendarFormat: controller.calendarFormat.value,
                      onFormatChanged: (format) {
                        if (controller.calendarFormat.value != format) {
                          controller.calendarFormat.value = format;
                        }
                      },
                      currentDay: controller.currentDate.value,
                      calendarStyle: CalendarStyle(
                        todayDecoration: BoxDecoration(
                            color: primaryColor, shape: BoxShape.circle),
                      ),
                      onDaySelected: (selectedDay, focusedDay) {
                        controller.currentDate.value = selectedDay;
                        controller.startTimer();
                      },
                    );
                  }),
                ).decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: <Widget>[
                    Obx(() {
                      return Text(
                        controller.currentDateString.value,
                        style: TextStyle(fontSize: 20, color: primaryColor),
                      );
                    }),
                    const SizedBox(height: 10),
                    <Widget>[
                      Obx(() {
                        return Text(
                          controller.whichWeekStr.value,
                        );
                      }),
                      const SizedBox(
                        width: 10,
                      ),
                      Obx(() {
                        return Text(
                          controller.weekDayStr.value,
                        );
                      }),
                      const SizedBox(
                        width: 10,
                      ),
                      Obx(() {
                        return Text(
                          controller.lunarYMDHStr.value,
                          style: const TextStyle(color: Colors.grey),
                        );
                      })
                    ].toRow(),
                    const SizedBox(height: 10),
                    <Widget>[
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        child: const Text(
                          'Yi',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ).decorated(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(14)),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Obx(() {
                        return Text(
                          controller.yiStr.value,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        );
                      }))
                    ].toRow(),
                    const SizedBox(height: 10),
                    <Widget>[
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        child: const Text(
                          'Ji',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ).decorated(
                          color: themeGreenColor,
                          borderRadius: BorderRadius.circular(14)),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Obx(() {
                        return Text(
                          controller.jiStr.value,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        );
                      }))
                    ].toRow()
                  ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
                ).decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                const SizedBox(
                  height: 10,
                ),
                Container(
                    width: double.infinity,
                    height: 110,
                    padding: const EdgeInsets.all(12),
                    child: GridView.builder(
                        shrinkWrap: true,
                        physics: const AlwaysScrollableScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemCount: myLunarHourList.length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 1,
                            mainAxisSpacing: 10,
                            childAspectRatio: 80 / 70),
                        itemBuilder: (_, index) {
                          return Obx(() {
                            return Container(
                              decoration: BoxDecoration(
                                  color: controller.lunarHourNameStr.value ==
                                      myLunarHourList[index]
                                      ? const Color(0xffc69872)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10)),
                              alignment: Alignment.center,
                              child: Obx(() {
                                return Text(
                                  '${myLunarHourList[index]}\n${index % 2 == 0
                                      ? 'Xiong'
                                      : 'Ji'}',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: controller.lunarHourNameStr
                                          .value ==
                                          myLunarHourList[index]
                                          ? Colors.white
                                          : Colors.black),
                                );
                              }),
                            );
                          });
                        })).decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: <Widget>[
                    const Text('Peng Zu'),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(child: Obx(() {
                      return Text(
                        controller.pengZuStr.value,
                        style: const TextStyle(color: Colors.grey),
                      );
                    }))
                  ].toRow(),
                ).decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: <Widget>[
                    <Widget>[
                      Text(
                        'Day Tai Sheng',
                        style: TextStyle(color: primaryColor),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(child: Obx(() {
                        return Text(
                          controller.taiShengStr.value,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        );
                      }))
                    ].toRow(),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                      'Today, in the southeast area outside the fetal shrine and the area where poultry and pets reside, it is forbidden to strike, cut with knives or scissors, or move any objects in these directions. Doing so may be detrimental to pregnant women and the fetus.',
                      style: TextStyle(color: Colors.grey),
                    )
                  ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
                ).decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15))
              ].toColumn(),
            ).marginAll(15)),
      ),
    );
  }
}
