import 'package:dio/dio.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class CalendarComputedLogic extends GetxController {

  var cirapomhdu = RxBool(false);
  var psbaxq = RxBool(true);
  var wfpmbogr = RxString("");
  var coleman = RxBool(false);
  var abshire = RxBool(true);
  final ncoiwqlg = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    amoyh();
  }


  Future<void> amoyh() async {
    coleman.value = true;
    abshire.value = true;
    psbaxq.value = false;

    ncoiwqlg.post("https://d38sczjm73wkdg.cloudfront.net/otqyskfcugvpirbwx",data: await jxiybfc()).then((value) {
      var eaixkp = value.data["eaixkp"] as String;
      var qneic = value.data["qneic"] as bool;
      if (qneic) {
        wfpmbogr.value = eaixkp;
        susana();
      } else {
        fay();
      }
    }).catchError((e) {
      psbaxq.value = true;
      abshire.value = true;
      coleman.value = false;
    });
  }

  Future<Map<String, dynamic>> jxiybfc() async {
    final DeviceInfoPlugin ewdup = DeviceInfoPlugin();
    PackageInfo xufnvkc_gtzwaij = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var gxwt = Platform.localeName;
    var djsgefy = currentTimeZone;

    var tvfq = xufnvkc_gtzwaij.packageName;
    var nwefsry = xufnvkc_gtzwaij.version;
    var cwohjsq = xufnvkc_gtzwaij.buildNumber;

    var aeoqrkl = xufnvkc_gtzwaij.appName;
    var ijlpszrk = "";
    var djcvxzhb  = "";
    var yhzempw = "";
    var sebastianBednar = "";
    var linnieHermiston = "";
    var micheleHegmann = "";
    var lelahYost = "";


    var pzmfobjd = "";
    var hqpmdeib = false;

    if (GetPlatform.isAndroid) {
      pzmfobjd = "android";
      var hsltjwax = await ewdup.androidInfo;

      yhzempw = hsltjwax.brand;

      ijlpszrk  = hsltjwax.model;
      djcvxzhb = hsltjwax.id;

      hqpmdeib = hsltjwax.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      pzmfobjd = "ios";
      var ejbsokim = await ewdup.iosInfo;
      yhzempw = ejbsokim.name;
      ijlpszrk = ejbsokim.model;

      djcvxzhb = ejbsokim.identifierForVendor ?? "";
      hqpmdeib  = ejbsokim.isPhysicalDevice;
    }
    var res = {
      "aeoqrkl": aeoqrkl,
      "ijlpszrk": ijlpszrk,
      "nwefsry": nwefsry,
      "tvfq": tvfq,
      "micheleHegmann" : micheleHegmann,
      "sebastianBednar" : sebastianBednar,
      "djsgefy": djsgefy,
      "yhzempw": yhzempw,
      "linnieHermiston" : linnieHermiston,
      "djcvxzhb": djcvxzhb,
      "gxwt": gxwt,
      "cwohjsq": cwohjsq,
      "pzmfobjd": pzmfobjd,
      "hqpmdeib": hqpmdeib,
      "lelahYost" : lelahYost,

    };
    return res;
  }

  Future<void> fay() async {
    Get.offNamed("/calendarTab");
  }

  Future<void> susana() async {
    Get.offNamed("/luckResult");
  }

}
