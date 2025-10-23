import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get_x_master/get_x_master.dart';


class PageViewController extends GetXController {
  List<String> myPic = [
    'assets/Images/AutoList/pic1.png',
    'assets/Images/AutoList/khargosh.jpg',
    'assets/Images/AutoList/hasty.png',
  ];

  Timer?timer;
 final PageController _pageController =PageController(initialPage:1000 );




  PageController get pageController=>_pageController;


  @override
  void onInit(){
    super.onInit();
    timer = Timer.periodic(Duration(seconds: 2), (_) {
      if (_pageController.hasClients) {
        _pageController.nextPage(
          duration: Duration(milliseconds: 500),
          curve: Curves.decelerate,
        );
      }

      update();
    });

  }


}
