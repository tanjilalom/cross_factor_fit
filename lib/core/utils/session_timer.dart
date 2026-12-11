import 'dart:async';
import 'package:flutter/foundation.dart';

/// A pausable session clock shared by the meditation and breathing screens.
class SessionTimer extends ChangeNotifier {
  SessionTimer({required int seconds}) : _duration = seconds;

  int _duration;
  int _elapsed = 0;
  Timer? _timer;

  int get duration => _duration;
  int get elapsed => _elapsed;
  int get remaining => _duration - _elapsed;
  bool get isRunning => _timer?.isActive ?? false;
  bool get isComplete => remaining == 0;

  void toggle() {
    if (isRunning) {
      _timer?.cancel();
    } else {
      if (isComplete) _elapsed = 0;
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        _elapsed++;
        if (isComplete) _timer?.cancel();
        notifyListeners();
      });
    }
    notifyListeners();
  }

  void reset({int? seconds}) {
    _timer?.cancel();
    _duration = seconds ?? _duration;
    _elapsed = 0;
    notifyListeners();
  }

  static String format(int seconds) =>
      '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
