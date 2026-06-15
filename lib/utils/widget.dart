import 'dart:math' as math;

import 'package:flutter/material.dart';

Widget gameWidget(
  BuildContext context, {
  required String text,
  required Color color,
  required double timerValue,
  required Color itemColor0,
  required Color itemColor1,
  required Color itemColor2,
}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 25),
    width: MediaQuery.of(context).size.width,
    decoration: BoxDecoration(
      color: Color(0xffFAFAFA),
      borderRadius: BorderRadius.circular(40),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          offset: Offset(0, 2),
          blurRadius: 3,
          spreadRadius: 1,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 15),
        Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 48,
            letterSpacing: 8,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 10),
        gameColorItem(itemColor: itemColor0, value: timerValue),
        SizedBox(height: 40),
        gameColorItem(itemColor: itemColor1, value: timerValue),
        SizedBox(height: 40),
        gameColorItem(itemColor: itemColor2, value: timerValue),
        SizedBox(height: 40),
      ],
    ),
  );
}

Widget gameColorItem({
  required Color itemColor,
  required double value,
}) {
  return Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: itemColor,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 3,
          spreadRadius: 2,
          offset: Offset(0, 4),
        ),
      ],
    ),
    width: 115,
    height: 115,
    child: SizedBox(
      width: 80,
      height: 80,
      child: timerUI(itemColor, value),
    ),
  );
}

Widget timerUI(Color color, double value) {
  return Container(
    padding: EdgeInsets.all(18),
    child: Transform.scale(
      scaleX: -1,
      child: Transform.rotate(
        angle: math.pi,
        child: CircularProgressIndicator(
          backgroundColor: Colors.white,
          color: color,
          strokeCap: StrokeCap.square,
          strokeWidth: 3,
          value: value,
        ),
      ),
    ),
  );
}
