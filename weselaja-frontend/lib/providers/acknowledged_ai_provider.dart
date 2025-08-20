import 'package:flutter/material.dart';

class AcknowledgedAiProvider extends ChangeNotifier {
  final Set<String> _acknowledgedIds = {};

  bool isAcknowledged(String? id) {
    if (id == null) return false;
    return _acknowledgedIds.contains(id);
  }

  void acknowledge(String? id) {
    if (id == null) return;
    if (_acknowledgedIds.add(id)) {
      notifyListeners();
    }
  }

  Set<String> get acknowledgedIds => _acknowledgedIds;
}
