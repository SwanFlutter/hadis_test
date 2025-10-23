
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BuildSliverAppBar extends StatelessWidget {
  const BuildSliverAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: true,
      snap: true,
      backgroundColor: Color.fromARGB(255, 241, 235, 228),
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SvgPicture.asset('assets/Icons/person.svg', height: 27),

          Padding(
            padding: const EdgeInsets.only(right: 10, left: 10),
            child: Container(
              color: Color.fromARGB(255, 228, 218, 206),
              width: 1,
              height: 25,
            ),
          ),

          SvgPicture.asset('assets/Icons/shopping-cart.svg', height: 22),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 30),
          child: Text(
            'فیدیبو',
            style: TextStyle(fontFamily: 'MjFantezy', fontSize: 30),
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
    );
  }
}
