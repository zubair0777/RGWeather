import 'package:final_project_weather_app/models/weather_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class WeatherService {

  final String apiKey = "f5641505dc33dd11be5d4320d383a7d0";

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse ( "https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey");
    final response = await http.get(url);
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return Weather.fromJson(data);
    } else {
      throw Exception("Failed to load weather data");
    }

  }
}