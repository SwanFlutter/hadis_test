import 'package:get_x_master/get_x_master.dart';

import '../controllers/navigationBarController.dart';
import '../controllers/pageview_controller.dart';
import '../controllers/theme_controller.dart';
import '../controllers/time_controller.dart';

class MyBindings implements Bindings {
  @override
  void dependencies() {
    // ایجاد فوری ThemeController برای اجرای onInit و اعمال تم ذخیره‌شده
    Get.put(ThemeController());
    Get.smartLazyPut(() => TimeController());
    Get.smartLazyPut(() => PageViewController());
    Get.smartLazyPut(() => MainController());
  }
}
