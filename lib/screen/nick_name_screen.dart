import 'package:flutter/material.dart';
import 'package:module_c_stroop_test/utils/info.dart';

class NickNameScreen extends StatefulWidget {
  const NickNameScreen({super.key});

  @override
  State<NickNameScreen> createState() => _NickNameScreenState();
}

class _NickNameScreenState extends State<NickNameScreen> {
  List<String> imagePath = [
    'img_1.png',
    'img_2.png',
    'img_3.png',
    'img_4.png',
    'img_5.png',
    'img_6.png',
    'img_7.png',
    'img_8.png',
    'img_9.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            appbar(),
            SizedBox(),
            Expanded(child: nickNameInput()),
          ],
        ),
      ),
    );
  }

  Widget nickNameInput() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      width: MediaQuery.widthOf(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: Color(0xffFAFAFA),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Choose your avatar",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
          ),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: Color(0xffCCCCCC))),
          Text(
            "Nickname",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
          ),
        ],
      ),
    );
  }

  Widget appbar() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      alignment: Alignment.center,
      color: green(),
      width: MediaQuery.widthOf(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          logoImage(50),
          SizedBox(width: 10),
          Text(
            "Stroopy",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 35,
            ),
          ),
        ],
      ),
    );
  }
}
