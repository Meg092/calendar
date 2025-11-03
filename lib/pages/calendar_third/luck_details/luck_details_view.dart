import 'package:chinese_calendar/main.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_details/luck_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'luck_details_logic.dart';

class LuckDetailsPage extends GetView<LuckDetailsLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.title),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: GetBuilder<LuckDetailsLogic>(builder: (_) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                child: <Widget>[
                  const Text(
                    'Date range',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  <Widget>[
                    Expanded(
                        child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Obx(() {
                        return Text(
                          controller.startTimeStr.value,
                          textAlign: TextAlign.center,
                        );
                      }),
                    )
                            .decorated(
                                color: const Color(0xffefefef),
                                borderRadius: BorderRadius.circular(10))
                            .gestures(onTap: () {
                      controller.selectTime();
                    })),
                    const SizedBox(
                      width: 50,
                    ),
                    Expanded(
                        child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Obx(() {
                        return Text(
                          controller.endTimeStr.value,
                          textAlign: TextAlign.center,
                        );
                      }),
                    )
                            .decorated(
                                color: const Color(0xffefefef),
                                borderRadius: BorderRadius.circular(10))
                            .gestures(onTap: () {
                      controller.selectTime(isStart: false);
                    }))
                  ].toRow(),
                  const SizedBox(
                    height: 10,
                  ),
                  <Widget>[
                    const Text('Open birthday celebration'),
                    Obx(() {
                      return Switch(
                          value: controller.openBirthday.value,
                          activeTrackColor: Colors.green,
                          onChanged: (v) {
                            controller.openBirthday.value = v;
                          });
                    })
                  ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                  Obx(() {
                    return Visibility(
                        visible: controller.openBirthday.value,
                        child: Container(
                          width: double.infinity,
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: <Widget>[
                            Obx(() {
                              return Text(controller.birthdayStr.value);
                            }),
                            const Icon(
                              Icons.keyboard_arrow_right,
                              size: 25,
                              color: Colors.black,
                            )
                          ].toRow(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween),
                        )
                            .decorated(
                                color: const Color(0xffefefef),
                                borderRadius: BorderRadius.circular(10))
                            .marginOnly(top: 10)
                            .gestures(onTap: () {
                          controller.selectBirthday();
                        }));
                  }),
                  const SizedBox(
                    height: 10,
                  ),
                  <Widget>[
                    <Widget>[
                      const Text('Just weekends'),
                      const SizedBox(
                        width: 10,
                      ),
                      Obx(() {
                        return Switch(
                            value: controller.openWeek.value,
                            activeTrackColor: Colors.green,
                            onChanged: (v) {
                              controller.openWeek.value = v;
                              controller.findAuspiciousDates();
                            });
                      })
                    ].toRow(),
                    <Widget>[
                      const Text('Just auspicious'),
                      const SizedBox(
                        width: 10,
                      ),
                      Obx(() {
                        return Switch(
                            value: controller.openTopLuck.value,
                            activeTrackColor: Colors.green,
                            onChanged: (v) {
                              controller.openTopLuck.value = v;
                              controller.findAuspiciousDates();
                            });
                      })
                    ].toRow()
                  ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                ].toColumn(),
              ).decorated(
                  color: Colors.white, borderRadius: BorderRadius.circular(10)),
              const SizedBox(
                height: 10,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                child: <Widget>[
                  Container(
                    width: double.infinity,
                    height: 40,
                    alignment: Alignment.center,
                    child: Text(
                      'Query results: ${controller.luckCount} entries matching the date',
                      style: TextStyle(color: primaryColor),
                    ),
                  ).decorated(
                      color: const Color(0xffffebec),
                      borderRadius: BorderRadius.circular(4)),
                  const SizedBox(
                    height: 10,
                  ),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.luckList.length,
                      itemBuilder: (_, index) {
                        return LuckItem(controller.luckList[index]);
                      })
                ].toColumn(),
              ).decorated(
                  color: Colors.white, borderRadius: BorderRadius.circular(10))
            ].toColumn(),
          );
        }).marginAll(15)),
      ),
    );
  }
}
