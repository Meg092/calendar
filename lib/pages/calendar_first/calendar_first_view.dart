import 'package:chinese_calendar/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'calendar_first_logic.dart';

class CalendarFirstPage extends GetView<CalendarFirstLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chinese calendar'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              child: <Widget>[
                Obx(() {
                  return Text(
                    controller.topYMStr.value,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  );
                }),
                const SizedBox(
                  width: 5,
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 25,
                  color: Colors.grey,
                )
              ].toRow(mainAxisSize: MainAxisSize.min),
            )
                .decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20))
                .gestures(onTap: () {
              controller.selectDate();
            }),
            Obx(() {
              return Text(
                controller.topDayStr.value,
                style: TextStyle(
                    fontSize: 150,
                    fontWeight: FontWeight.bold,
                    height: 0.9,
                    color: themeGreenColor),
              );
            }),
            SizedBox(
              height: 80,
              child: <Widget>[
                Expanded(
                    child: Container(
                  child: <Widget>[
                    Obx(() {
                      return Text(
                        controller.lunarYMDStr.value,
                        style: TextStyle(fontSize: 14, color: themeGreenColor),
                      );
                    }),
                    Obx(() {
                      return Text(
                        controller.lunarYearStr.value,
                        style: const TextStyle(
                            fontSize: 14, color: Color(0xffb16a33)),
                      );
                    }),
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                ).decorated(
                        border: BoxBorder.fromLTRB(
                            top: BorderSide(width: 1, color: borderColor1),
                            bottom: BorderSide(width: 1, color: borderColor1),
                            left: BorderSide(width: 1, color: borderColor1)))),
                Expanded(
                    child: Container(
                  alignment: Alignment.center,
                  child: Obx(() {
                    return Text(
                      controller.jieqiStr.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xffb16a33),
                          fontWeight: FontWeight.bold),
                    );
                  }),
                ).decorated(color: borderColor1)),
                Expanded(
                    child: Container(
                  child: <Widget>[
                    Obx(() {
                      return Text(
                        controller.weekStr.value,
                        style: TextStyle(fontSize: 14, color: themeGreenColor),
                      );
                    }),
                    const Text(
                      'MONDAY',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color: Color(0xffb16a33)),
                    )
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                ).decorated(
                        border: BoxBorder.fromLTRB(
                            top: BorderSide(width: 1, color: borderColor1),
                            bottom: BorderSide(width: 1, color: borderColor1),
                            left: BorderSide(width: 1, color: borderColor1)))),
              ].toRow(),
            ),
            SizedBox(
              height: 250,
              child: <Widget>[
                Expanded(
                    child: <Widget>[
                  Expanded(
                      child: Container(
                    width: double.infinity,
                    child: <Widget>[
                      Text(
                        'Underworld',
                        style: TextStyle(fontSize: 14, color: themeGreenColor),
                      ),
                      Obx(() {
                        return Text(
                          controller.heidaoStr.value,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        );
                      })
                    ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                  ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              right: BorderSide(width: 1, color: borderColor2),
                              bottom:
                                  BorderSide(width: 1, color: borderColor2)))),
                  Expanded(
                      child: Container(
                    child: <Widget>[
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        child: const Text(
                          'Yi',
                          style: TextStyle(color: Colors.white),
                        ),
                      ).decorated(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(14)),
                      Obx(() {
                        return Text(
                          controller.dayYiStr.value,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 4,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        );
                      })
                    ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                  ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              right: BorderSide(width: 1, color: borderColor2),
                              bottom:
                                  BorderSide(width: 1, color: borderColor2))))
                ].toColumn()),
                Expanded(
                    child: Container(
                  child: <Widget>[
                    Expanded(
                        child: <Widget>[
                      Expanded(
                          child: <Widget>[
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          child: Text(
                            'Xi',
                            style: TextStyle(color: themeGreenColor),
                          ),
                        ).decorated(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: themeGreenColor)),
                        const SizedBox(
                          height: 10,
                        ),
                        Obx(() {
                          return Text(
                            controller.xiStr.value,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          );
                        })
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center)),
                      Expanded(
                          child: <Widget>[
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          child: Text(
                            'Cai',
                            style: TextStyle(color: themeGreenColor),
                          ),
                        ).decorated(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: themeGreenColor)),
                        const SizedBox(
                          height: 10,
                        ),
                        Obx(() {
                          return Text(
                            controller.caiStr.value,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          );
                        })
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center))
                    ].toRow()),
                    Expanded(
                        child: <Widget>[
                      Expanded(
                          child: <Widget>[
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          child: Text(
                            'Gui',
                            style: TextStyle(color: themeGreenColor),
                          ),
                        ).decorated(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: themeGreenColor)),
                        const SizedBox(
                          height: 10,
                        ),
                        Obx(() {
                          return Text(
                            controller.guiStr.value,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          );
                        })
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center)),
                      Expanded(
                          child: <Widget>[
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          child: Text(
                            'She',
                            style: TextStyle(color: themeGreenColor),
                          ),
                        ).decorated(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: themeGreenColor)),
                        const SizedBox(
                          height: 10,
                        ),
                        Obx(() {
                          return Text(
                            controller.shengStr.value,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500),
                          );
                        })
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center))
                    ].toRow())
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                ).decorated(
                        color: Colors.white,
                        border: BoxBorder.fromLTRB(
                          bottom: BorderSide(width: 1, color: borderColor2),
                        ))),
                Expanded(
                    child: <Widget>[
                  Expanded(
                      child: Container(
                    width: double.infinity,
                    child: <Widget>[
                      Text(
                        'Damn Dragon',
                        style: TextStyle(fontSize: 14, color: themeGreenColor),
                      ),
                      Obx(() {
                        return Text(
                          controller.dayChongStr.value,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        );
                      })
                    ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                  ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              left: BorderSide(width: 1, color: borderColor2),
                              bottom:
                                  BorderSide(width: 1, color: borderColor2)))),
                  Expanded(
                      child: Container(
                    child: <Widget>[
                      Container(
                        width: 28,
                        height: 28,
                        alignment: Alignment.center,
                        child: const Text(
                          'Ji',
                          style: TextStyle(color: Colors.white),
                        ),
                      ).decorated(
                          color: themeGreenColor,
                          borderRadius: BorderRadius.circular(14)),
                      Obx(() {
                        return Text(
                          controller.dayJiStr.value,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 4,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        );
                      })
                    ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                  ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              left: BorderSide(width: 1, color: borderColor2),
                              bottom:
                                  BorderSide(width: 1, color: borderColor2))))
                ].toColumn()),
              ].toRow(),
            ),
            SizedBox(
              height: 240,
              child: <Widget>[
                Container(
                  width: 145,
                  child: <Widget>[
                    Text(
                      '''Today's Five Elements''',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14,
                          color: themeGreenColor,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    <Widget>[
                      const Text('Elemental Fours'),
                      Obx(() {
                        return Text(
                          controller.dayTianGanStr.value,
                          style:
                              TextStyle(fontSize: 14, color: themeGreenColor),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                    <Widget>[
                      const Text('Yin Zi'),
                      Obx(() {
                        return Text(
                          controller.dayDizhiStr.value,
                          style:
                              TextStyle(fontSize: 14, color: themeGreenColor),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                    <Widget>[
                      const Text('Na Yin'),
                      Obx(() {
                        return Text(
                          controller.dayNayingStr.value,
                          style:
                              TextStyle(fontSize: 14, color: themeGreenColor),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                    <Widget>[
                      const Text('28 Xiu'),
                      Obx(() {
                        return Text(
                          controller.day28XiuStr.value,
                          style:
                              TextStyle(fontSize: 14, color: themeGreenColor),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                    <Widget>[
                      const Text('Tian Sheng'),
                      Obx(() {
                        return Text(
                          controller.day12ShengStr.value,
                          style:
                              TextStyle(fontSize: 14, color: themeGreenColor),
                        );
                      })
                    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                ).decorated(
                    color: Colors.white,
                    border: BoxBorder.fromLTRB(
                        right: BorderSide(width: 1, color: borderColor2),
                        bottom: BorderSide(width: 1, color: borderColor2))),
                Expanded(
                    child: Container(
                  child: <Widget>[
                    Expanded(
                        child: Container(
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: <Widget>[
                          <Widget>[
                            const Text('Geng'),
                            const Text('Zi'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Xin'),
                            const Text('Chou'),
                            const Text('Ji')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Ren'),
                            const Text('Yin'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Gui'),
                            const Text('Mao'),
                            const Text('Ji')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Jia'),
                            const Text('Chen'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Yi'),
                            const Text('Si'),
                            const Text('Ji')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Bing'),
                            const Text('Wu'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            Text(
                              'Ding',
                              style: TextStyle(color: themeGreenColor),
                            ),
                            Text('Wei',
                                style: TextStyle(color: themeGreenColor)),
                            Text('Ji', style: TextStyle(color: themeGreenColor))
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Wu'),
                            const Text('Shen'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Ji'),
                            const Text('You'),
                            const Text('Ji')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Geng'),
                            const Text('Xu'),
                            const Text('Xiong')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[
                            const Text('Xin'),
                            const Text('Hai'),
                            const Text('Ji')
                          ].toColumn(
                              mainAxisAlignment: MainAxisAlignment.center),
                          const SizedBox(
                            width: 3,
                          ),
                        ].toRow(),
                      ),
                    ).decorated(
                            color: Colors.white,
                            border: BoxBorder.fromLTRB(
                                bottom: BorderSide(
                                    width: 1, color: borderColor2)))),
                    Expanded(
                        child: <Widget>[
                      Expanded(
                          flex: 3,
                          child: Container(
                            child: <Widget>[
                              Text(
                                'Peng zu',
                                style: TextStyle(color: themeGreenColor),
                              ),
                              Obx(() {
                                return Text(
                                  controller.dayPengZuStr.value,
                                  textAlign: TextAlign.center,
                                );
                              })
                            ].toColumn(
                                mainAxisAlignment: MainAxisAlignment.center),
                          ).decorated(
                              color: Colors.white,
                              border: BoxBorder.fromLTRB(
                                  right: BorderSide(
                                      width: 1, color: borderColor2)))),
                      Expanded(
                          flex: 2,
                          child: Container(
                            child: <Widget>[
                              Text(
                                'Zodiac Signs',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: themeGreenColor),
                              ),
                              Obx(() {
                                return Text(
                                  controller.dayShengXiaoStr.value,
                                  textAlign: TextAlign.center,
                                );
                              })
                            ].toColumn(
                                mainAxisAlignment: MainAxisAlignment.center),
                          ).decorated(
                            color: Colors.white,
                          )),
                    ].toRow())
                  ].toColumn(),
                ).decorated(color: Colors.white)),
                SizedBox(
                  width: 110,
                  child: <Widget>[
                    Expanded(
                        child: Container(
                      width: double.infinity,
                      child: <Widget>[
                        Text(
                          'Day Si Zhu',
                          style: TextStyle(color: themeGreenColor),
                        ),
                        <Widget>[
                          <Widget>[const Text('Yi'), const Text('Si')]
                              .toColumn(),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[const Text('Bing'), const Text('Xu')]
                              .toColumn(),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[const Text('Ren'), const Text('Xu')]
                              .toColumn(),
                          const SizedBox(
                            width: 3,
                          ),
                          <Widget>[const Text('Ding'), const Text('Wei')]
                              .toColumn()
                        ].toRow(mainAxisAlignment: MainAxisAlignment.center)
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                    ).decorated(
                            color: Colors.white,
                            border: BoxBorder.fromLTRB(
                                left: BorderSide(width: 1, color: borderColor2),
                                bottom: BorderSide(
                                    width: 1, color: borderColor2)))),
                    Expanded(
                        child: Container(
                      width: double.infinity,
                      child: <Widget>[
                        Text(
                          'Day Tai Sheng',
                          style: TextStyle(color: themeGreenColor),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Obx(() {
                          return Text(
                            controller.dayTaiShengStr.value,
                            textAlign: TextAlign.center,
                          );
                        })
                      ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                    ).decorated(
                            color: Colors.white,
                            border: BoxBorder.fromLTRB(
                                left: BorderSide(width: 1, color: borderColor2),
                                bottom:
                                    BorderSide(width: 1, color: borderColor2))))
                  ].toColumn(),
                )
              ].toRow(),
            ),
            SizedBox(
              height: 100,
              child: <Widget>[
                SizedBox(
                  width: 145,
                  child: Container(
                    child: <Widget>[
                      Text(
                        'Wu Hou',
                        style: TextStyle(color: themeGreenColor),
                      ),
                      Obx(() {
                        return Text(
                          controller.wuhouStr.value,
                          textAlign: TextAlign.center,
                        );
                      })
                    ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                  ).decorated(
                      color: Colors.white,
                      border: BoxBorder.fromLTRB(
                          right: BorderSide(width: 1, color: borderColor2))),
                ),
                Expanded(
                    child: <Widget>[
                  Expanded(
                      flex: 3,
                      child: Container(
                        child: <Widget>[
                          Text(
                            'Day Ji Xin',
                            style: TextStyle(color: themeGreenColor),
                          ),
                          const Text(
                            'YueKong MuCang SiXiang ShouRi',
                            textAlign: TextAlign.center,
                          )
                        ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                      ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              top: BorderSide(width: 1, color: borderColor2),
                              right:
                                  BorderSide(width: 1, color: borderColor2)))),
                  Expanded(
                      flex: 2,
                      child: Container(
                        child: <Widget>[
                          Text(
                            'Ri Lu',
                            style: TextStyle(color: themeGreenColor),
                          ),
                          const Text(
                            'HaiMingHuLu',
                            textAlign: TextAlign.center,
                          )
                        ].toColumn(mainAxisAlignment: MainAxisAlignment.center),
                      ).decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              top: BorderSide(width: 1, color: borderColor2))))
                ].toRow()),
                SizedBox(
                  width: 110,
                  child: Container(
                          child: <Widget>[
                    Text(
                      'Jin Fu Jing',
                      style: TextStyle(color: themeGreenColor),
                    ),
                    const Text(
                      'Jiao ji',
                    )
                  ].toColumn(mainAxisAlignment: MainAxisAlignment.center))
                      .decorated(
                          color: Colors.white,
                          border: BoxBorder.fromLTRB(
                              left: BorderSide(width: 1, color: borderColor2))),
                )
              ].toRow(),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: <Widget>[
                <Widget>[
                  const Text(
                    'Watch at all times',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Obx(() {
                    return Text(
                      controller.lunarHourNameStr.value,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 27,
                          color: Color(0xffc69872)),
                    );
                  }),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Obx(() {
                      return Text(
                        controller.lunarHourMinuteStr.value,
                        style: const TextStyle(color: Colors.white),
                      );
                    }),
                  ).decorated(
                      color: const Color(0xffc69872),
                      borderRadius: BorderRadius.circular(20))
                ].toColumn(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: SizedBox(
                  height: 80,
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
                                '${myLunarHourList[index]}\n${index % 2 == 0 ? 'Xiong' : 'Ji'}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: controller.lunarHourNameStr.value ==
                                            myLunarHourList[index]
                                        ? Colors.white
                                        : Colors.black),
                              );
                            }),
                          );
                        });
                      }),
                ))
              ].toRow(),
            )
                .decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10))
                .marginSymmetric(horizontal: 15),
            const SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: <Widget>[
                const Text(
                  'Hourly folk customs signs',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 10,
                ),
                <Widget>[
                  Expanded(
                      child: <Widget>[
                    <Widget>[
                      const Text('Eye twitching: '),
                      Expanded(
                          child: Text(
                        'Left main prosperity, right has minor prosperity',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                    <Widget>[
                      const Text('Ear heat: '),
                      Expanded(
                          child: Text(
                        'The main person has guests coming to seek help',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                    <Widget>[
                      const Text('Muscle tremor: '),
                      Expanded(
                          child: Text(
                        'The main person has good fortune and joy coming their way',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                    <Widget>[
                      const Text('Sneeze: '),
                      Expanded(
                          child: Text(
                        'The main person has pleasant food and drink experiences',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                    <Widget>[
                      const Text('Bursting sound: '),
                      Expanded(
                          child: Text(
                        'The main person has bad luck and ominous events',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                    <Widget>[
                      const Text('Dog bark: '),
                      Expanded(
                          child: Text(
                        '''The main person's spouse has an affair and experiences financial gain''',
                        style: TextStyle(
                            color: Colors.grey.shade500, fontSize: 12),
                      ))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Tinnitus: '),
                          Expanded(
                              child: Text(
                                'The left main branch feeds the right one.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Facial heat: '),
                          Expanded(
                              child: Text(
                                'The main branch has disputes and conflicts in speech.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Heart shock: '),
                          Expanded(
                              child: Text(
                                'The main branch has a woman who misses it and brings good fortune.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Clothing remaining: '),
                          Expanded(
                              child: Text(
                                'The main branch is subject to bloodshed and disasters, and nothing can be prevented.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Fire escaping: '),
                          Expanded(
                              child: Text(
                                'The main branch has good fortune and prosperity.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        <Widget>[
                          const Text('Roosting restlessness: '),
                          Expanded(
                              child: Text(
                                'The main branch loses its six domestic animals and everything goes wrong.',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 12),
                              ))
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                  ].toColumn()),
                ].toRow(crossAxisAlignment: CrossAxisAlignment.start)
              ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
            )
                .decorated(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10))
                .marginSymmetric(horizontal: 15)
          ].toColumn(),
        ).marginSymmetric(vertical: 15)),
      ),
    );
  }
}
