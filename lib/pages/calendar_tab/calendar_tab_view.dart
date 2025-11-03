import 'package:chinese_calendar/pages/calendar_first/calendar_first_view.dart';
import 'package:chinese_calendar/pages/calendar_second/calendar_second_view.dart';
import 'package:chinese_calendar/pages/calendar_third/calendar_third_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'calendar_tab_logic.dart';

class CalendarTabPage extends GetView<CalendarTabLogic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: [
          CalendarFirstPage(),
          CalendarSecondPage(),
          CalendarThirdPage()
        ],
      ),
      bottomNavigationBar: Obx(()=>_navCaBars()),
    );
  }

  Widget _navCaBars() {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(
          icon: Image.asset('assets/item0Grey.png',fit: BoxFit.cover,width: 22, height: 22,),
          activeIcon:Image.asset('assets/item0Light.png',fit: BoxFit.cover,width: 22, height: 22,),
          label: 'Today',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item1Grey.png',fit: BoxFit.cover,width: 22, height: 22,),
          activeIcon:Image.asset('assets/item1Light.png',fit: BoxFit.cover,width: 22, height: 22,),
          label: 'Calendar',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item2Grey.png',fit: BoxFit.cover,width: 22, height: 22,),
          activeIcon:Image.asset('assets/item2Light.png',fit: BoxFit.cover,width: 22, height: 22,),
          label: 'Other',
        ),
      ],
      currentIndex: controller.currentIndex.value,
      onTap: (index) {
        controller.currentIndex.value = index;
        controller.pageController.jumpToPage(index);
      },
    );
  }
}
