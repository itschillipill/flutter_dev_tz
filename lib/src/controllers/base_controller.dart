import 'package:flutter/foundation.dart';

abstract class Controller<T> with ChangeNotifier {
  T _state;
  T get state => _state;
  String get name;

  Controller(this._state);

  @protected
  void setState(T newState) {
    if (identical(_state, newState)) return;
    _state = newState;
    notifyListeners();
  }

  @protected
  void onError(Object error, StackTrace stackTrace);
}
