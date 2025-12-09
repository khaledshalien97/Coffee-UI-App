import 'package:coffee_ui_app/screens/details_screen/widgets/image_of_coffee.dart';
import 'package:coffee_ui_app/screens/details_screen/widgets/info_of_coffee.dart';
import 'package:flutter/material.dart';


class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int selectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [imageOfCoffee(context), infoOfCoffee(context)]),
    );
  }
}
