import 'package:chinese_calendar/pages/calendar_computed/calendar_computed_binding.dart';
import 'package:chinese_calendar/pages/calendar_computed/calendar_computed_view.dart';
import 'package:chinese_calendar/pages/calendar_first/calendar_first_binding.dart';
import 'package:chinese_calendar/pages/calendar_first/calendar_first_view.dart';
import 'package:chinese_calendar/pages/calendar_second/calendar_second_binding.dart';
import 'package:chinese_calendar/pages/calendar_second/calendar_second_view.dart';
import 'package:chinese_calendar/pages/calendar_tab/calendar_tab_binding.dart';
import 'package:chinese_calendar/pages/calendar_tab/calendar_tab_view.dart';
import 'package:chinese_calendar/pages/calendar_third/calendar_third_binding.dart';
import 'package:chinese_calendar/pages/calendar_third/calendar_third_view.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_details/luck_details_binding.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_details/luck_details_view.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_details/luck_result.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_list/luck_list_binding.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_list/luck_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lunar/lunar.dart';
import 'package:get/get.dart';

Color primaryColor = const Color(0xffff0000);
Color bgColor = const Color(0xfff9f4ee);
Color themeGreenColor = const Color(0xff008238);
Color borderColor1 = const Color(0xffebd6c4);
Color borderColor2 = const Color(0xffb2a8a0);
List<String> myLunarHourList = [
  'GengZi',
  'XinChou',
  'RenYin',
  'GuiMao',
  'JiaChen',
  'YiSi',
  'BingWu',
  'DingWei',
  'WuShen',
  'JiYou',
  'GengXu',
  'XinHai'
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  I18n.setLanguage('en');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: Movie,
      initialRoute: '/',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.light(
          primary: primaryColor,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          titleTextStyle:const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: primaryColor,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
          elevation: 0,
          backgroundColor: Colors.white,
        )
      ),
    );
  }
}
List<GetPage<dynamic>> Movie = [
  GetPage(name: '/', page: () => CalendarComputedView(), binding: CalendarComputedBinding()),
  GetPage(name: '/calendarTab', page: () => CalendarTabPage(), binding: CalendarTabBinding()),
  GetPage(name: '/calendarFirst' , page: () => CalendarFirstPage(), binding: CalendarFirstBinding()),
  GetPage(name: '/calendarSecond' , page: () => CalendarSecondPage(), binding: CalendarSecondBinding()),
  GetPage(name: '/calendarThird' , page: () => CalendarThirdPage(), binding: CalendarThirdBinding()),
  GetPage(name: '/luckList', page: () => LuckListPage(), binding: LuckListBinding()),
  GetPage(name: '/luckDetail', page: () => LuckDetailsPage(), binding: LuckDetailsBinding()),
  GetPage(name: '/luckResult', page: () => LuckResult()),
];