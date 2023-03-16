import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'contact.dart';
import 'contact_row.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final contactRows = defaultContacts
        .map((contact) => ContactRow(contact: contact))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Contact list")),
      body: ListView(children: contactRows),
    );
  }
}


