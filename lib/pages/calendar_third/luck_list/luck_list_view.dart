import 'package:chinese_calendar/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'luck_list_logic.dart';

class LuckListPage extends GetView<LuckListLogic> {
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
          child: <Widget>[
            Container(
              width: double.infinity,
              height: 225,
              padding: const EdgeInsets.all(12),
              child: <Widget>[
                const Text(
                  'Commonly used',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 95 / 39),
                    itemCount: controller.luckTitles0.length,
                    itemBuilder: (_, index) {
                      return Container(
                        alignment: Alignment.center,
                        child: Text(
                          controller.luckTitles0[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(color: primaryColor),
                        ),
                      )
                          .decorated(
                              color: const Color(0xffffebec),
                              borderRadius: BorderRadius.circular(4))
                          .gestures(onTap: () {
                        Get.toNamed('/luckDetail',
                            arguments: controller.luckTitles0[index]);
                      });
                    })
              ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10)),
            const SizedBox(
              height: 15,
            ),
            Container(
              width: double.infinity,
              height: 105,
              padding: const EdgeInsets.all(12),
              child: <Widget>[
                const Text(
                  'Marriage',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 95 / 39),
                    itemCount: controller.luckTitles1.length,
                    itemBuilder: (_, index) {
                      return Container(
                        alignment: Alignment.center,
                        child: Text(
                          controller.luckTitles1[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(color: primaryColor),
                        ),
                      )
                          .decorated(
                              color: const Color(0xffffebec),
                              borderRadius: BorderRadius.circular(4))
                          .gestures(onTap: () {
                        Get.toNamed('/luckDetail',
                            arguments: controller.luckTitles1[index]);
                      });
                    })
              ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10)),
            const SizedBox(
              height: 15,
            ),
            Container(
              width: double.infinity,
              height: 225,
              padding: const EdgeInsets.all(12),
              child: <Widget>[
                const Text(
                  'Life',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 95 / 39),
                    itemCount: controller.luckTitles2.length,
                    itemBuilder: (_, index) {
                      return Container(
                        alignment: Alignment.center,
                        child: Text(
                          controller.luckTitles2[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(color: primaryColor),
                        ),
                      )
                          .decorated(
                              color: const Color(0xffffebec),
                              borderRadius: BorderRadius.circular(4))
                          .gestures(onTap: () {
                        Get.toNamed('/luckDetail',
                            arguments: controller.luckTitles2[index]);
                      });
                    })
              ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(10)),
          ].toColumn(),
        ).marginAll(15)),
      ),
    );
  }
}
