import 'package:flutter/material.dart';

String? playerName;
String? playerImage;
ValueNotifier<int> score = ValueNotifier(0);

Color red() => Color(0xffCF0505);
Color orange() => Color(0xffFFA500);
Color yellow() => Color(0xffFFC700);
Color green() => Color(0xff00A991);
Color blue() => Color(0xff10A8FE);
Color purple() => Color(0xffC00DCF);

Widget logoImage(double size) {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.25),
          blurRadius: 2,
          spreadRadius: 1,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Image.asset(
      "assets/image/img.png",
      width: size,
      alignment: Alignment.center,
    ),
  );
}
