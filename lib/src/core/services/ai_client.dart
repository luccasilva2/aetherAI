import 'dart:convert';
import 'package:http/http.dart' as http;
import 'app_state.dart';

class AIClient {
  // Use 10.0.2.2 for Android emulator to access localhost backend, or localhost for iOS/Web.
  // In a real app, this would be an Env variable.
  static const String baseUrl = 'http://127.0.0.1:8000/api/v1';

  static Future<Map<String, dynamic>> processChat(String message) async {
    final isOffline = appState.isOfflineMode.value;
    
    final response = await http.post(
      Uri.parse('$baseUrl/chat'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'message': message,
        'is_offline': isOffline,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to connect to AI Service: ${response.statusCode}');
    }
  }

  static Future<Map<String, dynamic>> processReceipt(List<int> fileBytes, String filename) async {
    final isOffline = appState.isOfflineMode.value;
    
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/process-receipt?is_offline=$isOffline'));
    request.files.add(http.MultipartFile.fromBytes('file', fileBytes, filename: filename));
    
    var response = await request.send();
    if (response.statusCode == 200) {
      return jsonDecode(await response.stream.bytesToString());
    } else {
      throw Exception('Failed to connect to AI Service: ${response.statusCode}');
    }
  }
}
