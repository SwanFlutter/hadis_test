import 'dart:async';
import 'dart:ui';

import 'package:get_x_master/get_x_master.dart';


class TimeController extends GetXController {
  final List<String> texts = ['سلام', 'خوش آمدید', 'اینجا فیدیبواست'];
  int _index = 0;
  Timer? timer;

  int get index => _index;

  @override
  void onInit() {
    super.onInit();
    timer = Timer.periodic(Duration(seconds: 2), (_) {
      _index = (_index + 1) % texts.length;
      update();
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

  double getFontSize(int num) {
    switch (num) {
      case 0:
        return 15;
      case 1:
        return 18;
      case 2:
        return 25;
      default:
        return 15;
    }
  }

  FontWeight getFontWeight(int num) {
    switch (num) {
      case 0:
        return FontWeight.w600;
      case 1:
        return FontWeight.w100;
      case 2:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }
}
