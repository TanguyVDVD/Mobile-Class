
import 'package:flutter/material.dart';


class SOSViewModel extends ChangeNotifier {

  var SOSMessage = " I'm having an emergency at @loc, send help!";

  String get message => SOSMessage;

  void setMessage(message) {
    SOSMessage = message;
    notifyListeners();
  }

}