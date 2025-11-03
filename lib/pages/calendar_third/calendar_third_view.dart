import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'calendar_third_logic.dart';

class CalendarThirdPage extends GetView<CalendarThirdLogic> {
  Widget _item(int index) {
    final titles = ['Check on the auspicious day', 'App version'];
    return Container(
      width: double.infinity,
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: <Widget>[
        Text(titles[index]),
        index == 0
            ? const Icon(
                Icons.keyboard_arrow_right,
                size: 25,
                color: Colors.grey,
              )
            : Obx(() {
                return Text(
                  controller.appVersion.value,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                );
              })
      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
    )
        .decorated(color: Colors.white, borderRadius: BorderRadius.circular(10))
        .marginOnly(bottom: 10)
        .gestures(onTap: () {
      if (index == 0) {
        Get.toNamed('/luckList');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Other'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[_item(0), _item(1)].toColumn(),
        ).marginAll(15)),
      ),
    );
  }
}
