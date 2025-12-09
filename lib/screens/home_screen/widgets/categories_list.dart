import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';

class CategoryItem {
  final String name;
  final String icon;

  CategoryItem({required this.name, required this.icon});
}

class CategoriesList extends StatefulWidget {
  const CategoriesList({super.key});

  @override
  State<CategoriesList> createState() => _CategoriesListState();
}

class _CategoriesListState extends State<CategoriesList> {
  int selectedCategory = 0;

  final List<CategoryItem> categories = [
    CategoryItem(name: "Cappuccino", icon: "assets/images/cappuccino.png"),
    CategoryItem(name: "Cold Brew", icon: "assets/images/cold_brew.png"),
    CategoryItem(name: "Expresso", icon: "assets/images/expresso.png"),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        commonTextWidget(
          text: "Categories",
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xff4E3118),
        ),
      SizedBox(height: 15),
        SizedBox(
          height: 60,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = categories[index];
              final bool isSelected = selectedCategory == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xff0E6B42) : Colors.white,
                    borderRadius: BorderRadius.circular(45),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                        color: Colors.black.withOpacity(0.08),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Image.asset(item.icon, height: 18),
                      const SizedBox(width: 10),
                      commonTextWidget(
                        text: item.name,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? const Color(0xffFFFFFF)
                            : const Color(0xff4E3118),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
