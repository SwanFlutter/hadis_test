import 'dart:ui';

import 'package:flutter/material.dart';

class AppDataBase {
  static List<VoiceNew> get voiceNewListView {
    return [
      VoiceNew(
        image: 'assets/Images/Book/book1-1.jpg',
        bookName: 'تفکر سریع و کند',
        autherName: 'دنیل کافمن',
        price: '15.500',
      ),
      VoiceNew(
        image: 'assets/Images/Book/book7.jpg',
        bookName: 'وقتی نیچه گریست',
        autherName: 'الوین',
        price: '18.500',
      ),
      VoiceNew(
        image: 'assets/Images/Book/book6.jpg',
        bookName: 'تاملاتی برای انسان فانی',
        autherName: 'الیور',
        price: '156.500',
      ),
      VoiceNew(
        image: 'assets/Images/Book/book5.jpg',
        bookName: 'مرگ ایوان ایلیج',
        autherName: 'لئو تولیسوی',
        price: '258.500',
      ),
      VoiceNew(
        image: 'assets/Images/Book/book4.jpg',
        bookName: 'ثروتند ترین مرد بابل',
        autherName: 'جورچ سیموئل',
        price: '6545.500',
      ),
    ];
  }

  static List<CarouselSliderList> get carousel {
    return [
      CarouselSliderList(
        text1: 'زندگی کردن با نادانی',
        text2: 'ولو انسان فرعون باشد بدون ارزش است',
        color: Colors.blue,
        imageBook: 'assets/Images/AutoList/artjpg.jpg',
      ),
      CarouselSliderList(
        text1: 'زندگی کردن با نادانی',
        text2: 'ولو انسان فرعون باشد بدون ارزش است',
        color: Colors.purpleAccent,
        imageBook: 'assets/Images/AutoList/hasty.png',
      ),
      CarouselSliderList(
        text1: 'زندگی کردن با نادانی',
        text2: 'ولو انسان فرعون باشد بدون ارزش است',
        color: Colors.pinkAccent,
        imageBook: 'assets/Images/AutoList/khargosh.jpg',
      ),
      CarouselSliderList(
        text1: 'زندگی کردن با نادانی',
        text2: 'ولو انسان فرعون باشد بدون ارزش است',
        color: Colors.green,
        imageBook: 'assets/Images/AutoList/artjpg.jpg',
      ),

    ];
  }
}
//************************************************************************
class VoiceNew {
  final String image;
  final String bookName;
  final String autherName;
  final String price;

  VoiceNew({
    required this.image,
    required this.bookName,
    required this.autherName,
    required this.price,
  });
}

//___________________________________________________________________________
class CarouselSliderList {
  final String text1;
  final String text2;
  final String imageBook;
  final Color color;

  CarouselSliderList({
    required this.text1,
    required this.text2,
    required this.color,
    required this.imageBook,
  });
}
