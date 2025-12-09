import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';

AppBar appBarWidget() {
  return AppBar(
    actionsPadding: EdgeInsets.all(10),
    backgroundColor: Color(0xffFDFDFD),
    centerTitle: true,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.location_on, color: Color(0xff0E6B42), size: 22),
        commonTextWidget(
          text: "Los Angeles, USA",
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xff4E3118),
        ),
      ],
    ),
    actions: [
      Image.asset("assets/images/notification.png"),
    ],
    leading: Padding(
      padding: const EdgeInsets.only(left: 15),
      child: CircleAvatar(
        radius: 15,
        backgroundColor: Color(0xffD9D9D9).withOpacity(0.50),
        child: IconButton(
          onPressed: () {},
          icon: Icon(Icons.person, color: Colors.black),
        ),
      ),
    ),
  );
}
