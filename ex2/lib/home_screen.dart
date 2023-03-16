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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Properties to rent/sell",
      home: Scaffold(
        appBar: AppBar(title: const Text("Properties to rent/sell")),
        body: Container(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: SizedBox(
              width: 512.0,
              child: ListView.builder(
                itemCount: defaultProperties.length,
                itemBuilder: (context, index) =>
                    PropertyRow(property: defaultProperties[index]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
