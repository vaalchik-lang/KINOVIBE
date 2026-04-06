import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MemoryService extends ChangeNotifier {
  static SharedPreferences? _prefs;
  List<String> _liked = [];

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  MemoryService() {
    _load();
  }

  void _load() {
    _liked = _prefs?.getStringList('liked') ?? [];
  }

  void _save() {
    _prefs?.setStringList('liked', _liked);
    notifyListeners();
  }

  void addLiked(String movie) {
    if (!_liked.contains(movie)) {
      _liked.add(movie);
      _save();
    }
  }

  String getContextHint() {
    if (_liked.isEmpty) return '';
    return '\n[Пользователю понравилось: ${_liked.take(5).join(", ")}]';
  }
}
