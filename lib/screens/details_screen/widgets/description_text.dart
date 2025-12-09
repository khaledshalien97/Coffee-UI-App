import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

Column descriptionText() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      commonTextWidget(
        text: "About",
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Color(0xff4E3118),
      ),
      SizedBox(height: 10),
      ReadMoreText(
        "Cappuccinos  is the richest of all coffee types and hence uses cream instead of milk for the primary ingredient along with double espresso,This blend creates a smooth, bold flavor and a velvety texture that makes cappuccinos a favorite for those who enjoy a strong yet creamy coffee experience",
        trimLines: 3,
        colorClickableText: Color(0xff0E6B42),
        trimMode: TrimMode.Line,
        trimCollapsedText: 'Read more',
        trimExpandedText: 'Read less',
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          color: Color(0xff4E3118),
          fontWeight: FontWeight.w500,
        ),
        moreStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          color: Color(0xff0E6B42),
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  );
}
