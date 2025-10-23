import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_x_master/get_x_master.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/pageview_controller.dart';
import '../controllers/time_controller.dart';
import '../database/data.dart';
import 'profile.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AppDataBase.voiceNewListView;
    final dataCarousel = AppDataBase.carousel;
    double size = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          floating: true,
          snap: true,

          title: Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(
              'فیدیبو',
              style: TextStyle(fontFamily: 'MjFantezy', fontSize: 30),
            ),
          ),

          actions: [
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SvgPicture.asset(
                    'assets/Icons/shopping-cart.svg',
                    height: 22,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(right: 10, left: 10),
                    child: Container(
                      color: Theme.of(context).iconTheme.color,
                      width: 1,
                      height: 25,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Get.to(() => Profile());
                    },
                    child: SvgPicture.asset(
                      'assets/Icons/person.svg',
                      height: 27,
                    ),
                  ),
                ],
              ),
            ),
          ],
          expandedHeight: 150,
          flexibleSpace: FlexibleSpaceBar(
            background: Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
                top: 110,
                bottom: 10,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 30, 15, 30),
            child: Container(
              height: 70,
              color: Color(0xFF02234F),
              child: Center(
                child: GetBuilder<TimeController>(
                  builder: (value) {
                    return Text(
                      value.texts[value.index],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: value.getFontSize(value.index),
                        fontWeight: value.getFontWeight(value.index),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: Stack(
              children: [
                GetBuilder<PageViewController>(
                  builder: (controller) {
                    return SizedBox(
                      height: 200,
                      child: PageView.builder(
                        controller: controller.pageController,
                        itemBuilder: (context, index) {
                          final realIndex = index % controller.myPic.length;
                          return Image.asset(
                            controller.myPic[realIndex],
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: GetBuilder<PageViewController>(
                      builder: (controller) {
                        if (!controller.pageController.hasClients) {
                          return SizedBox.shrink();
                        }
                        return SmoothPageIndicator(
                          controller: controller.pageController,
                          count: controller.myPic.length,
                          effect: ExpandingDotsEffect(
                            activeDotColor: Colors.black,
                            dotHeight: 8,
                            dotWidth: 8,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 330,
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              itemCount: data.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    20,
                    index == 19 ? 15 : 11,
                    20,
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: Theme.of(context).colorScheme.surface,
                        ),
                        width: (size / 2) - 18,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                              child: Material(
                                elevation: 4,
                                color: Colors.transparent,
                                child: Image.asset(
                                  data[index].image,
                                  width: size / 3.5,
                                  height: size / 3.5,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(data[index].bookName),
                            Text(data[index].autherName),
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('ت'),
                                SizedBox(width: 5),
                                Text(
                                  data[index].price
                                      .convertToPersianDigitsForNew(
                                        data[index].price,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (index == 4 || index == 1 || index == 2)
                        Positioned(
                          child: Image.asset(
                            'assets/Icons/mark.jpg',
                            width: 30,
                            height: 30,
                          ),
                        ),
                      if (index == 0) ...[
                        Positioned(
                          child: Image.asset(
                            'assets/Icons/mark.jpg',
                            width: 30,
                            height: 30,
                          ),
                        ),
                        Positioned(
                          left: 30,
                          child: Image.asset(
                            'assets/Icons/big.jpg',
                            width: 30,
                            height: 30,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: CarouselSlider.builder(
              itemCount: dataCarousel.length,
              itemBuilder: (context, index, realIndex) {
                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    8,
                    0,
                    index == dataCarousel.length - 1 ? 12 : 0,
                    0,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: dataCarousel[index].color,
                      borderRadius: BorderRadius.circular(3),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              dataCarousel[index].text1,
                              style: TextStyle(fontSize: 18),
                            ),
                            Text(
                              dataCarousel[index].text2,
                              style: TextStyle(fontSize: 8),
                            ),
                          ],
                        ),

                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset(
                            dataCarousel[index].imageBook,
                            width: MediaQuery.of(context).size.width / 3,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                height: 200,
                viewportFraction: 0.8,
                enableInfiniteScroll: false,
                padEnds: false,
                scrollPhysics: BouncingScrollPhysics(),
                autoPlay: true,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
