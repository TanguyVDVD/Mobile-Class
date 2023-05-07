

import 'package:flutter/material.dart';


class SOSViewModel extends ChangeNotifier {

  List<String> number = [];

  void addInList(String number) {
    this.number.add(number);
    notifyListeners();
  }

  void removeInList(int number) {
    this.number.removeAt(number);
    notifyListeners();
  }

  var SOSMessage = " I'm having an emergency at @loc, send help!";

  String get message => SOSMessage;

  void setMessage(message) {
    SOSMessage = message;
    notifyListeners();
  }

}