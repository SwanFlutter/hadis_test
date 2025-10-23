import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_x_master/get_x_master.dart';

import '../controllers/theme_controller.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    double widthSize = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('پروفایل'),
        leading: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(
            'assets/Icons/arrow-right.svg',
            width: 20,
            height: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          children: [
            Container(
              width: widthSize,
              height: 300,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
              child: Container(
                width: widthSize,
                height: 260,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        customSnackBar(context);
                      },
                      child: buildRow(
                        context,
                        'حالت نمایش صفحه',
                        'data',
                        Icons.sunny_snowing,
                      ),
                    ),
                    BuildDivider(),
                    buildRow(
                      context,
                      'پشتیبانی و سوال های متداول',
                      '',
                      Icons.headset_mic_sharp,
                    ),
                    BuildDivider(),
                    buildRow(
                      context,
                      'به روز رسانی',
                      'نسخه جدید',
                      Icons.update,
                    ),
                    BuildDivider(),
                    buildRow(
                      context,
                      'امتیاز به فیدیبو',
                      '',
                      Icons.star_outline_rounded,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding buildRow(
    BuildContext context,
    String title,
    String data,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 20, left: 10, right: 10),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 10),
          Text(title, style: Theme.of(context).textTheme.bodyMedium),
          Spacer(),
          Text(data),

          Icon(Icons.arrow_forward_ios, size: 15),
        ],
      ),
    );
  }
}

//_____________________________________________________________
void customSnackBar(BuildContext context) {
  Get.bottomSheet(
    Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      height: 240,
      child: Column(
        children: [
          InkWell(
            onTap: () {
              Get.smartFind<ThemeController>().setLight();
              Get.back();
            },
            child: rowTheme(Icons.wb_sunny_outlined, 'حالت روشن'),
          ),
          BuildDivider(),
          InkWell(
            onTap: () {
              Get.smartFind<ThemeController>().setDark();
              Get.back();
            },

            child: rowTheme(Icons.mode_night_outlined, 'حالت تاریک'),
          ),
          BuildDivider(),
          InkWell(
            onTap: () {
              Get.smartFind<ThemeController>().setSystem();
              Get.back();
            },

            child: rowTheme(Icons.sunny_snowing, 'پیروی از دستگاه'),
          ),
        ],
      ),
    ),
    barrierColor: Colors.black.withOpacity(0.6),
  );
}

Row rowTheme(IconData icon, String themeName) {
  return Row(
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 20, left: 8, right: 10, bottom: 20),
        child: Icon(icon),
      ),

      Text(themeName),
    ],
  );
}

class BuildDivider extends StatelessWidget {
  const BuildDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Divider(height: 0.5),
    );
  }
}
