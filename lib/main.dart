import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:get_x_storage/get_x_storage.dart';

import 'bindings/bindings.dart';
import 'controllers/navigationBarController.dart';
import 'theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // آماده‌سازی Flutter
  await GetXStorage.init(); // مقداردهی اولیه GetXStorage
  // ThemeController در onInit تم ذخیره‌شده را اعمال می‌کند
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      textDirection: TextDirection.rtl,
      initialBinding: MyBindings(),
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      // تم اولیه سیستم؛ ThemeController در onInit با Get.changeThemeMode به‌روزرسانی می‌کند
      themeMode: ThemeMode.system,
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
      builder: (MainController controller) {
        return Scaffold(
          body: controller.pages[controller.currentIndex],

          bottomNavigationBar: AnimatedBottomNavigationBar(
            icons: [
              Icons.home_filled,
              Icons.ac_unit,
              Icons.category_outlined,
              Icons.menu_book,
            ],
            activeIndex: controller.currentIndex,
            onTap: (index) {
              controller.changeIndex(index);
            },
            gapLocation: GapLocation.none,
            backgroundColor: Theme.of(context).colorScheme.surface,
            activeColor: Colors.black,
            inactiveColor: Theme.of(context).iconTheme.color,
            //other params
          ),
        );
      },
    );
  }
}
