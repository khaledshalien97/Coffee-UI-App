import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Stack imageOfCoffee(BuildContext context) {
  return Stack(
    children: [
      Container(
        height: 450,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/img_coffee/cappuccino_4.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
      Positioned(
        left: 20,
        right: 20,
        top: 40,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: SvgPicture.asset("assets/svg_images/arrow.svg"),
            ),

            Image.asset("assets/images/favorite.png"),
          ],
        ),
      ),

      Positioned(
        bottom: 50,
        left: 20,
        right: 20,
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                commonTextWidget(
                  text: "Cappuccino",
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffFCFCFC),
                ),
                commonTextWidget(
                  text: "with chocalate",
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xffFCFCFC),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
