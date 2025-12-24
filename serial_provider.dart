import 'package:flutter/material.dart';
import 'serial_model.dart';

class SerialProvider extends ChangeNotifier {
  SerialModel? _serial;

  SerialModel? get serial => _serial;

  void updateSerial(SerialModel serial) {
    _serial = serial;
    notifyListeners();
  }
}
