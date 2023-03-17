class Property {
  final bool isRent;
  final bool isHouse;
  final String square2;
  final String numberRoom;
  final String price;

  Property({required this.isRent, required this.isHouse, required this.square2, required this.numberRoom, required this.price});
}

List<Property> _createProperties() {

  final properties1 = [
    for (var i = 0; i < 10; i++)
      Property(isRent: false, isHouse: true, square2: "4", numberRoom: "5", price: "$i")
  ];

  final properties2 = List.generate(10, (i) => Property(isRent: true, isHouse: false, square2: "4", numberRoom: "3", price: "$i"));

  return [...properties1, ...properties2];
}

final defaultProperties = _createProperties();