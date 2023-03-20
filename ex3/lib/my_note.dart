import 'package:flutter/material.dart';

class MyNote {

  final String title;

  final String text;

  MyNote({Key? key, required this.title, required this.text});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other &&
          other is MyNote &&
          runtimeType == other.runtimeType &&
          title == other.title;

  @override
  int get hashCode => super.hashCode ^ title.hashCode;


}

List<MyNote> _createNotes() {
  final notes1 = [
    for (var i = 0; i < 10; i++)
      MyNote(title: "Title N° $i", text: "Text about $i")
  ];

  return [...notes1];
}

final defaultNotes = _createNotes();