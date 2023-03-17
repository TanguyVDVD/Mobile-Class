import 'dart:developer';

import 'package:ex2/property.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'property_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var isRent = false;

  @override
  Widget build(BuildContext context) {
    final displayedProperties = [
      for (var property in defaultProperties)
        if (isRent && property.isRent)
          property
        else if (!isRent && !property.isRent)
          property
    ];

    return MaterialApp(
      title: "Properties to rent/sell",
      home: Scaffold(
        appBar: AppBar(title: const Text("Properties to rent/sell")),
        body: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Switch(
                // This bool value toggles the switch.
                value: isRent,
                activeColor: Colors.red,
                onChanged: (bool value) {
                  // This is called when the user toggles the switch.
                  setState(() {
                    isRent = value;
                  });
                },
              ),
              Expanded(
                child: SizedBox(
                  width: 512.0,
                  child: ListView.builder(
                    itemCount: displayedProperties.length,
                    itemBuilder: (context, index) =>
                        PropertyRow(property: displayedProperties[index]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  var isRent = false;

  void _toggleFavorites() => setState(() => isRent = !isRent);

  @override
  Widget build(BuildContext context) {
    return Switch(
      // This bool value toggles the switch.
      value: isRent,
      activeColor: Colors.red,
      onChanged: (bool value) {
        // This is called when the user toggles the switch.
        setState(() {
          isRent = value;
        });
      },
    );
  }
}
