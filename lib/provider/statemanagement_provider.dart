import 'package:flutter/cupertino.dart';

class StateManagementProvider with ChangeNotifier{

  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void updateIndex(int newIndex) {
    _currentIndex = newIndex;
    notifyListeners();
  }

}