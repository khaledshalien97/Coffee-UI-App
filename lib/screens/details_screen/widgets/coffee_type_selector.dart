import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';

Container coffeeTypeSelector() {
  return Container(
    height: 50,
    margin: const EdgeInsets.symmetric(vertical: 35),
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.62),
      borderRadius: BorderRadius.circular(28),
      boxShadow: [
        BoxShadow(
          blurRadius: 16,
          offset: const Offset(0, 6),
          color: Colors.black.withOpacity(0.08),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        commonTextWidget(
          text: "Coffee",
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: Color(0xff000000),
        ),
        VerticalDivider(color: Color(0xff4E3118), thickness: 1, width: 20),
        commonTextWidget(
          text: "Chocolate",
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: Color(0xff000000),
        ),
        VerticalDivider(color: Color(0xff4E3118), thickness: 1, width: 20),
        commonTextWidget(
          text: "Roasted",
          fontSize: 12,
          fontWeight: FontWeight.w300,
          color: Color(0xff000000),
        ),
      ],
    ),
  );
}