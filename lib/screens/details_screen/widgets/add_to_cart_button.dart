import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';

Align addToCartButton() {
  return Align(
          alignment: AlignmentGeometry.center,
          child: SizedBox(
            height: 70,
            width: 290,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0E6B42),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                elevation: 0,
              ),
              onPressed: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  commonTextWidget(
                    text: "Add to cart",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffFCFCFC),
                  ),
                  Container(width: 2, height: 40, color: Colors.white),
                  commonTextWidget(
                    text: "\$ 5.45",
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffFCFCFC),
                  ),
                ],
              ),
            ),
          ),
        );
}

