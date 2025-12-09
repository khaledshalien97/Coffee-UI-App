import 'package:flutter/material.dart';

class CoffeeSize extends StatefulWidget {
  const CoffeeSize({super.key});

  @override
  State<CoffeeSize> createState() => _CoffeeSizeState();
}

class _CoffeeSizeState extends State<CoffeeSize> {
  String selected = "Small"; // صارت داخل الـ State
  final List<String> sizes = ["Small", "Medium", "Large"];

  @override
  Widget build(BuildContext context) {
    return Wrap(
         spacing: 22, 
      alignment: WrapAlignment.center,
      children: sizes.map((size) {
        final isSelected = size == selected;
        return ChoiceChip(
          label: Text(
            size,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF5B3A24),
            ),
          ),
          showCheckmark: false,
          selected: isSelected,
          onSelected: (_) {
            setState(() {
              selected = size; // تغيّر القيمة وتعيد بناء الـ UI
            });
          },
          selectedColor: const Color(0xFF0E6B42),
          backgroundColor: const Color(0xFFF5F5F5),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(45),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        );
      }).toList(),
    );
  }
}
