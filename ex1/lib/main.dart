import 'package:ex1/NobelWidget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const HomeScreen());
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'View a Nobel Prize',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('View a Nobel Prize'),
        ),
        body: Column(
          children: [
            NobelWidget(motivation: "${laureate1['motivation']}", surname: "TES", firstname: "sg",)
          ],
        ),
      ),
    );
  }

}

const laureate1 = {
  "id": "819",
  "firstname": "Al",
  "surname": "Gore",
  "motivation":
  "\"for their efforts to build up and disseminate greater knowledge about man-made climate change, and to lay the foundations for the measures that are needed to counteract such change\"",
  "share": "2"
};
