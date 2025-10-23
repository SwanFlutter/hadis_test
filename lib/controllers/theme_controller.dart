// import 'package:flutter/material.dart';
// import 'package:get_x_master/get_x_master.dart';
//
// enum AvailableTheme { light, dark, system }
//
// class ThemeController extends GetXController {
//   var appThemeMode = AvailableTheme.system.obs;
//
//   void setLight() {
//     appThemeMode.value = AvailableTheme.light;
//     Get.changeThemeMode(ThemeMode.light);
//   }
//
//   void setDark() {
//     appThemeMode.value = AvailableTheme.dark;
//     Get.changeThemeMode(ThemeMode.dark);
//   }
//
//   void setSystem() {
//     appThemeMode.value = AvailableTheme.system;
//     Get.changeThemeMode(ThemeMode.system);
//   }
// }

import 'package:flutter/material.dart';

import 'package:get_x_master/get_x_master.dart';
import 'package:get_x_storage/get_x_storage.dart';

enum AvailableTheme { light, dark, system }

class ThemeController extends GetXController {
  var appThemeMode = AvailableTheme.system.obs;
  final _storage = GetXStorage();

  @override
  void onInit() {
    super.onInit();
    // خواندن مقدار ذخیره شده (درصورت وجود)
    String? savedTheme = _storage.read(key:'theme');
    if (savedTheme != null) {
      // اعمال تم بلافاصله
      switch (savedTheme) {
        case 'light':
          appThemeMode.value = AvailableTheme.light;
          Get.changeThemeMode(ThemeMode.light);
          break;
        case 'dark':
          appThemeMode.value = AvailableTheme.dark;
          Get.changeThemeMode(ThemeMode.dark);
          break;
        default:
          appThemeMode.value = AvailableTheme.system;
          Get.changeThemeMode(ThemeMode.system);
      }
    }
  }

  void setLight() {
    appThemeMode.value = AvailableTheme.light;
    Get.changeThemeMode(ThemeMode.light);
    _storage.write(key:  'theme', value:  'light'); // ذخیره در حافظه
  }

  void setDark() {
    appThemeMode.value = AvailableTheme.dark;
    Get.changeThemeMode(ThemeMode.dark);
    _storage.write(key:  'theme', value:  'dark');
  }

  void setSystem() {
    appThemeMode.value = AvailableTheme.system;
    Get.changeThemeMode(ThemeMode.system);
    _storage.write(key:  'theme', value:  'system');
  }
}
