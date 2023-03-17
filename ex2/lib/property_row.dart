import 'package:flutter/material.dart';

import 'property.dart';
import 'package:flutter/material.dart';

class PropertyRow extends StatelessWidget {
  final Property property;

  const PropertyRow({
    Key? key,
    required this.property,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
        title: Row(
          children: [
            Text(
              property.isHouse
                  ? "House of ${property.square2}m2"
                  : "Flat of ${property.square2}m2",
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black),
            ),
            Text(
              property.isRent ? " To rent" : " To buy",
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black),
            ),
          ],
        ),
        subtitle: Text(
          "${property.numberRoom} bedroooms - ${property.square2}€",
          style: const TextStyle(
              fontSize: 12, fontWeight: FontWeight.w400, color: Colors.orange),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(property.isRent ? Icons.star : Icons.star_border),
            Icon(property.isHouse ? Icons.house : Icons.house_outlined),
          ],
        ));
  }
}
