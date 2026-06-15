import 'dart:async';

import 'package:flutter/material.dart';
import 'package:module_c_stroop_test/screen/nick_name_screen.dart';
import 'package:module_c_stroop_test/utils/info.dart';
import 'package:module_c_stroop_test/utils/widget.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> with TickerProviderStateMixin {
  late TabController controller = TabController(
    length: 3,
    vsync: this,
    initialIndex: 0,
  );

  double timerValue = 0.0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    controller.addListener(onTabChanged);
  }

  void onTabChanged() {
    if (controller.indexIsChanging) return;
    final idx = controller.index;
    if (idx == 1 || idx == 2) {
      startTimer();
    } else {
      stopTimer();
    }
  }

  void startTimer() {
    stopTimer();
    setState(() => timerValue = 0.0);
    timer = Timer.periodic(Duration(milliseconds: 500), (timer) =>
        setState(() {
          timerValue += 0.25;
          if (timerValue > 1.0) timerValue = 0.0;
        }));
  }

  void stopTimer(){
    timer?.cancel();
    timer = null;
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              appBar(),
              Expanded(child: tabBar()),
              button(),
            ],
          ),
        ),
      ),
    );
  }

  Widget tabBar() {
    return TabBarView(
      controller: controller,
      children: [
        tabPage0(),
        tabPage1(),
        tabPage2(),
      ],
    );
  }

  Widget button() {
    return GestureDetector(
      onTap: () =>
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => NickNameScreen(),
            ),
          ),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Color(0xff00A991),
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.symmetric(horizontal: 30),
        padding: EdgeInsets.symmetric(vertical: 14),
        width: MediaQuery
            .of(context)
            .size
            .width,
        child: Text(
          textAlign: TextAlign.center,
          "GET STARTED",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget appBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              logoImage(40),
              SizedBox(width: 10),
              Text(
                "Stroopy",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          ValueListenableBuilder(
              valueListenable: score,
              builder: (context, value, child) {
                return Text(
                  "Score: ${score.value}",
                  style: TextStyle(
                    color: Color(0xff00A991),
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                );
              }
          ),
        ],
      ),
    );
  }

  Widget indicator(int colorIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: List.generate(
        3,
            (index) =>
            Container(
              width: 11,
              height: 11,
              decoration: BoxDecoration(
                color: index == colorIndex ? green() : Color(0xffD4D4D4),
                shape: BoxShape.circle,
              ),
            ),
      ),
    );
  }

  Widget tabPage0() {
    return Column(
      children: [
        SizedBox(height: 40),
        gameWidget(
          context,
          text: "YELLOW",
          color: red(),
          timerValue: 0.0,
          itemColor0: red(),
          itemColor1: green(),
          itemColor2: yellow(),
        ),
        SizedBox(height: 12),
        indicator(0),
        SizedBox(height: 20),
        Text(
          textAlign: TextAlign.center,
          "Select the correct color by reading\nthe word",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  Widget tabPage1() {
    score.value = 0;
    return Column(
      children: [
        SizedBox(height: 40),
        gameWidget(
          context,
          text: "YELLOW",
          color: red(),
          timerValue: timerValue,
          itemColor0: red(),
          itemColor1: green(),
          itemColor2: yellow(),
        ),
        SizedBox(height: 12),
        indicator(1),
        SizedBox(height: 20),
        Text(
          textAlign: TextAlign.center,
          "Check the countdown indicator",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }

  Widget tabPage2() {
    return Column(
      children: [
        SizedBox(height: 40),
        gameWidget(
          context,
          text: "GREEN",
          timerValue: 0.25,
          color: yellow(),
          itemColor0: blue(),
          itemColor1: green(),
          itemColor2: purple(),
        ),
        SizedBox(height: 12),
        indicator(2),
        SizedBox(height: 20),
        Text(
          textAlign: TextAlign.center,
          "Evaluate your agility",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}
