

import 'package:flutter/material.dart';


class SOSViewModel extends ChangeNotifier {

  List<String> numbers = [];

  void addInList(String number) {
    numbers.add(number);
    notifyListeners();
  }

  void removeInList(int number) {
    numbers.removeAt(number);
    notifyListeners();
  }

  var SOSMessage = " I'm having an emergency at @loc, send help!";

  String get message => SOSMessage;

  void setMessage(message) {
    SOSMessage = message;
    notifyListeners();
  }

}