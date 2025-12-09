import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/appbar.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/bottom_navbar_widget.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/categories_list.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/coffee_list.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/special_offer_widget.dart';
import 'package:coffee_ui_app/screens/home_screen/widgets/text_field_search.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFDFDFD),
      appBar: appBarWidget(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            commonTextWidget(
              text: "Good Morning, Khaled",
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Color(0xff4E3118),
            ),
            SizedBox(height: 16),
            textFeildSearch(),
            SizedBox(height: 20),
            CategoriesList(),
            SizedBox(height: 20),
            coffeeList(),
            specialOfferWidget(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBarWidget(),
    );
  }
}
