import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:coffee_ui_app/screens/home_screen/home_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEFA661), Color(0xFFF3A35D), Color(0xFFEFA661)],
            stops: [0, 40, 100],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset("assets/images/splash_logo.png"),
            commonTextWidget(
              text: "Coffee so good,\n your taste buds\n will love it",
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xff4E3118),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            commonTextWidget(
              text:
                  "the best grain, the finest roast, the \nmost powerful flavor",
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: Color(0xff4E3118),
              textAlign: TextAlign.center,
            ),
            Container(
              margin: EdgeInsets.fromLTRB(30, 70, 30, 20),
              child: SizedBox(
                height: 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E6B42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(65),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  },
                  child: commonTextWidget(
                    text: "Get Started",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffFCFCFC),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
