import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coffee_grade.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.11.156:5000/api';

  static Future<CoffeeGrade> gradeCoffee(String base64Image) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/grade-coffee'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'image': base64Image}),
      );

      if (response.statusCode == 200) {
        return CoffeeGrade.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to grade coffee: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error grading coffee: $e');
    }
  }

  static Future<Map<String, dynamic>> getBeanInfo() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/bean-info'));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get bean info: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error getting bean info: $e');
    }
  }

  static Future<bool> checkHealth() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/health'));

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
