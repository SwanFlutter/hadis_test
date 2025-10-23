
import 'package:flutter/cupertino.dart';
import 'package:get_x_master/get_x_master.dart';


import '../Screen/category.dart';
import '../Screen/fidibo.dart';
import '../Screen/home.dart';
import '../Screen/library.dart';

class MainController extends GetXController {
  int currentIndex = 0;
List<Widget> pages=[Home(),Fidibo(),Category1(),Library(),];
  void changeIndex(int index) {
    currentIndex = index;
    update();
  }
}
