import 'package:flutter/foundation.dart';
import '../models/symptom_response.dart';
import '../services/api_service.dart';

class SymptomProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  bool isLoading = false;
  SymptomResponse? result;
  String? error;

  Future<void> analyzeSymptoms(String symptoms, String token) async {
    isLoading = true; error = null; result = null;
    notifyListeners();
    try {
      result = await _api.analyzeSymptoms(symptoms: symptoms, token: token);
    } catch (e) {
      error = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false; notifyListeners();
    }
  }

  void clearResult() {
    result = null; error = null; notifyListeners();
  }
}
