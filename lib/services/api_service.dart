import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/symptom_response.dart';
import '../models/history_item.dart';
import '../utils/constants.dart';

class ApiService {
  // ─────────────────────────────────────────
  // AUTH
  // ─────────────────────────────────────────

  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await http.post(
      Uri.parse(AppConstants.registerEndpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password, 'fullName': fullName}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception(_parseError(response));
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(AppConstants.loginEndpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception(_parseError(response));
  }

  // ─────────────────────────────────────────
  // SYMPTOM ANALYSIS
  // ─────────────────────────────────────────

  Future<SymptomResponse> analyzeSymptoms({
    required String symptoms,
    required String token,
  }) async {
    final response = await http.post(
      Uri.parse(AppConstants.analyzeEndpoint),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'symptoms': symptoms}),
    );
    if (response.statusCode == 200) {
      return SymptomResponse.fromJson(jsonDecode(response.body));
    }
    throw Exception(_parseError(response));
  }

  // ─────────────────────────────────────────
  // HISTORY
  // ─────────────────────────────────────────

  Future<List<HistoryItem>> getHistory({required String token}) async {
    final response = await http.get(
      Uri.parse(AppConstants.historyEndpoint),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => HistoryItem.fromJson(json)).toList();
    }
    throw Exception(_parseError(response));
  }

  Future<void> deleteHistory({required String id, required String token}) async {
    final response = await http.delete(
      Uri.parse('${AppConstants.historyEndpoint}/$id'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 204) {
      throw Exception(_parseError(response));
    }
  }

  // ─────────────────────────────────────────
  // HELPERS
  // ─────────────────────────────────────────

  String _parseError(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      return body['message'] ?? 'Something went wrong (${response.statusCode})';
    } catch (_) {
      return 'Error ${response.statusCode}';
    }
  }
}
