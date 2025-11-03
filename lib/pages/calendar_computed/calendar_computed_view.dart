import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'calendar_computed_logic.dart';

class CalendarComputedView extends GetView<CalendarComputedLogic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(
          () => controller.abshire.value
              ? const CircularProgressIndicator(color: Colors.red)
              : buildError(),
        ),
      ),
    );
  }

  Widget buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              controller.amoyh();
            },
            icon: const Icon(
              Icons.restart_alt,
              size: 50,
            ),
          ),
        ],
      ),
    );
  }
}
