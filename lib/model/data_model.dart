class DataModel {
  final String name;
  final String subtitle;
  final String img;
  final double price;
  final double star;

  DataModel({
    required this.name,
    required this.subtitle,
    required this.img,
    required this.price,
    required this.star,
  });

  static List<DataModel> coffeeList = [
    DataModel(
      name: "Cappuccino",
      subtitle: "with chocalate",
      img: "assets/img_coffee/cappuccino_1.png",
      price: 5.75,
      star: 4.7,
    ),

    DataModel(
      name: "Cappuccino",
      subtitle: "with low fat milk",
       img: "assets/img_coffee/cappuccino_2.png",
      price: 5.5,
      star: 4.7,
    ),
  ];
}
