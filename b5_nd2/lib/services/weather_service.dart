import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  // API key OpenWeatherMap
  static const String apiKey = '5231683f5b8b7e0bfc28a05984f46e42';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  /// Lấy thông tin thời tiết theo tên thành phố
  /// Trả về đối tượng Weather nếu thành công
  /// Ném Exception nếu có lỗi
  Future<Weather> fetchWeather(String city) async {
    final url = Uri.parse(
      '$baseUrl?q=${Uri.encodeComponent(city)}&appid=$apiKey&units=metric',
    );

    try {
      final response = await http.get(url);

      // Debug log (bỏ comment nếu cần)
      // print('Request URL: $url');
      // print('Response status: ${response.statusCode}');
      // print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Weather.fromJson(jsonData, city);
      } else if (response.statusCode == 404) {
        throw Exception('❌ Thành phố "$city" không tồn tại.');
      } else {
        throw Exception('❌ Lỗi server: ${response.statusCode}');
      }
    } catch (e) {
      // Ném Exception với thông báo rõ ràng
      throw Exception('❌ Không thể kết nối đến server: $e');
    }
  }
}
