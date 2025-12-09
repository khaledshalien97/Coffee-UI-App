import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:coffee_ui_app/screens/details_screen/details_screen.dart';
import 'package:flutter/material.dart';

Column specialOfferWidget(BuildContext context) {
  return Column(
    children: [
      SizedBox(height: 20),
      Row(
        children: [
          commonTextWidget(
            text: "Special Offer ",
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Color(0xff4E3118),
          ),
          SizedBox(width: 10),
          Image.asset("assets/images/fire.png"),
        ],
      ),
      SizedBox(height: 15),
      InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailsScreen()),
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15),
          height: 127,
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            boxShadow: [
              BoxShadow(
                blurRadius: 6,
                offset: const Offset(0, 4),
                color: Colors.black.withOpacity(0.3),
              ),
            ],
            borderRadius: BorderRadius.circular(23),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ClipRRect(
                child: Image.asset("assets/img_coffee/cappuccino_3.png"),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Color(0xffEFA661),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: commonTextWidget(
                      text: "Discount sales",
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: 160,
                    child: commonTextWidget(
                      text:
                          "Get three ice flavoured Cappuccinos for the price of two",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff4E3118),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
