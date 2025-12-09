import 'package:flutter/material.dart';

TextField textFeildSearch() {
  return TextField(
    decoration: InputDecoration(
      hint: Text("Search Coffee..."),
      hintStyle: TextStyle(color: Color(0xffA09A9A)),
      fillColor: Color(0xffD9D9D9).withOpacity(0.50),
      filled: true,
      prefixIcon: Icon(Icons.search, color: Color(0xff4E3118)),
      suffixIcon: Container(
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xffEFA661),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.tune, color: Colors.white),
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(30),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(30),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(30),
      ),
    ),
  );
}
