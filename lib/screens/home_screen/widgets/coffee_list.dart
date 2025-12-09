import 'package:coffee_ui_app/screens/common_widgets/common_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:coffee_ui_app/model/data_model.dart';

SizedBox coffeeList() {
  return SizedBox(
    height: 260,
    child: ListView.separated(
      separatorBuilder: (_, __) => const SizedBox(width: 10),
      scrollDirection: Axis.horizontal,
      itemCount: DataModel.coffeeList.length,
      itemBuilder: (context, index) {
        var data = DataModel.coffeeList[index];
        return Container(
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(5),
          width: 175,
          decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 5,
                offset: const Offset(0, 4),
                color: Colors.black.withOpacity(0.4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(child: Image.asset(data.img, fit: BoxFit.fitWidth)),
              SizedBox(height: 20),
              commonTextWidget(
                text: data.name,
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xff000000),
              ),
              commonTextWidget(
                text: data.subtitle,
                fontSize: 10,
                fontWeight: FontWeight.w300,
                color: Color(0xff000000),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  commonTextWidget(
                    text: "\$ ${data.price}",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff4E3118),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xff0E6B42),
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ),
  );
}
