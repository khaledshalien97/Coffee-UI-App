import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:coffee_ui_app/screens/details_screen/widgets/add_to_cart_button.dart';
import 'package:coffee_ui_app/screens/details_screen/widgets/coffee_size.dart';
import 'package:coffee_ui_app/screens/details_screen/widgets/coffee_type_selector.dart';
import 'package:coffee_ui_app/screens/details_screen/widgets/description_text.dart';
import 'package:flutter/material.dart';

Align infoOfCoffee(BuildContext context) {
  return Align(
    alignment: Alignment.bottomCenter,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 40),
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.8,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(50),
          topRight: Radius.circular(50),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            coffeeTypeSelector(),
             commonTextWidget(
          text: "Coffee Size",
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: const Color(0xff4E3118),
        ),
        const SizedBox(height: 30),
            CoffeeSize(),
            SizedBox(height: 30),
            descriptionText(),
            SizedBox(height: 80),
            addToCartButton(),
                SizedBox(height: 30),
          ],
        ),
      ),
    ),
  );
}


