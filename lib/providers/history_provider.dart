import 'package:flutter/foundation.dart';
import '../models/history_item.dart';
import '../services/api_service.dart';

class HistoryProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  bool isLoading = false;
  List<HistoryItem> history = [];
  String? error;

  Future<void> loadHistory(String token) async {
    isLoading = true; error = null; notifyListeners();
    try {
      history = await _api.getHistory(token: token);
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false; notifyListeners();
    }
  }

  Future<void> deleteEntry(String id, String token) async {
    try {
      await _api.deleteHistory(id: id, token: token);
      history.removeWhere((h) => h.id == id);
      notifyListeners();
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
    }
  }
}
