import 'package:flutter/material.dart';
import 'package:module_c_stroop_test/screen/app_screen.dart';
import 'package:module_c_stroop_test/utils/info.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),
    );
    start();
  }

  void start() async {
    await controller.forward();
    await Future.delayed(Duration(seconds: 2));
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AppScreen()),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: Color(0xff00A991),
        child: Stack(
          children: [
            Positioned(top: 140, right: 0, left: 0, child: main()),
            Positioned(bottom: 50, left: -170, child: backImage()),
          ],
        ),
      ),
    );
  }

  Widget main() {
    return Column(
      children: [
        ScaleTransition(
          scale: logo(),
          child: logoImage(100),
        ),
        SlideTransition(
          position: mainText(),
          child: Text(
            "Stroopy",
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(height: 18),
        SlideTransition(
          position: subText(),
          child: Text(
            "Reacts to colors in 2 seconds",
            style: TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ],
    );
  }

  Widget backImage() {
    return FadeTransition(
      opacity: image(),
      child: Image.asset(
        "assets/image/img.png",
        width: 400,
        alignment: Alignment.center,
        opacity: AlwaysStoppedAnimation(0.3),
      ),
    );
  }

  CurvedAnimation curved(double begin, double end) {
    return CurvedAnimation(
      parent: controller,
      curve: Interval(begin, end, curve: Curves.easeInOut),
    );
  }

  Animation<Offset> mainText() {
    return Tween<Offset>(
      begin: Offset(10, 0),
      end: Offset.zero,
    ).animate(curved(0.2, 0.7));
  }

  Animation<Offset> subText() {
    return Tween<Offset>(
      begin: Offset(-10, 0),
      end: Offset.zero,
    ).animate(curved(0.3, 0.8));
  }

  Animation<double> logo() {
    return Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      curved(0, 0.6),
    );
  }

  Animation<double> image() {
    return Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      curved(0.4, 1),
    );
  }
}
