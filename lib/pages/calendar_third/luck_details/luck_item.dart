import 'package:chinese_calendar/main.dart';
import 'package:chinese_calendar/pages/calendar_third/luck_details/luck_details_logic.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

class LuckItem extends StatefulWidget {
  const LuckItem(this.list, {super.key});

  final List<LuckEntity> list;

  @override
  State<LuckItem> createState() => _LuckItemState();
}

class _LuckItemState extends State<LuckItem> {
  var isExpand = false.obs;

  @override
  Widget build(BuildContext context) {
    return <Widget>[
      Container(
        width: double.infinity,
        height: 40,
        child: <Widget>[
          <Widget>[
            Text('${widget.list.first.yearMonth}-'),
            Text(
              widget.list.length.toString(),
              style: TextStyle(color: primaryColor),
            ),
            const Text('Day')
          ].toRow(),
          Obx(() {
            return Icon(
              isExpand.value
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
              size: 25,
              color: Colors.grey,
            );
          })
        ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
      ).decorated(color: Colors.transparent).gestures(onTap: () {
        isExpand.value = !isExpand.value;
      }),
      Obx(() {
        return Visibility(
            visible: isExpand.value,
            child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.list.length,
                itemBuilder: (_, index) {
                  final entity = widget.list[index];
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    child: <Widget>[
                      <Widget>[
                        Text(entity.yearMonth),
                        Text(
                          entity.day,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15, vertical: 8),
                          child: Text(
                            entity.naYin,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.white),
                          ),
                        ).decorated(
                            color: const Color(0xffc69872),
                            borderRadius: BorderRadius.circular(20))
                      ].toColumn(),
                      const SizedBox(width: 10),
                      Expanded(
                          child: <Widget>[
                        <Widget>[
                          Expanded(
                              child: Text(
                            'XinShen: ${entity.xinShen}',
                            style: const TextStyle(color: Color(0xffc69872)),
                          )),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(
                            'TwelveShen: ${entity.twelveShen}',
                            textAlign: TextAlign.end,
                            style: const TextStyle(color: Color(0xffc69872)),
                          )),
                        ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                        const SizedBox(height: 10,),
                        Text(
                          entity.ji,
                          style: const TextStyle(color: Colors.grey),
                        )
                      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start))
                    ].toRow(crossAxisAlignment: CrossAxisAlignment.start),
                  ).decorated(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: borderColor2)).marginOnly(bottom: 10);
                }));
      }),
     const Divider(height: 15,color: Colors.grey,)
    ].toColumn();
  }
}
