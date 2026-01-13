// lib/services/weather_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  // --- IMPORTANT ---
  // Replace "YOUR_API_KEY_HERE" with your actual OpenWeatherMap API key.
  // To get a key, sign up for a free account at: https://openweathermap.org/appid
  static const String _apiKey = "ea7febb8f528b0e7e25bf708d54f7182";
  static const String _baseUrl = "https://api.openweathermap.org/data/2.5/weather";

  static Future<Weather> getWeather(String city) async {
    // 1. Check if the API key has been replaced.
    if (_apiKey == "YOUR_API_KEY_HERE") {
      throw Exception(
        "Invalid API Key. Please replace 'YOUR_API_KEY_HERE' in weather_service.dart with your actual OpenWeatherMap key.",
      );
    }

    // 2. Construct the URL for the API request.
    final Uri url = Uri.parse('$_baseUrl?q=$city&appid=$_apiKey&units=metric');

    try {
      // 3. Make the HTTP GET request.
      final response = await http.get(url);

      // 4. Check the HTTP response status code.
      if (response.statusCode == 200) {
        // If the server returns a 200 OK response, then parse the JSON.
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        // Handle "Unauthorized" error - usually an invalid API key.
        throw Exception(
            "Invalid API Key. Please check your key in weather_service.dart.");
      } else if (response.statusCode == 404) {
        // Handle "Not Found" error - the city doesn't exist in the API database.
        throw Exception("City not found. Please check the spelling.");
      } else {
        // Handle other potential server errors.
        throw Exception(
            "Failed to load weather data. Status code: ${response.statusCode}");
      }
    } catch (e) {
      // 5. Catch network errors or exceptions from the checks above.
      // Re-throw the original exception to be handled by the UI.
      // This preserves the specific error messages (e.g., "City not found").
      throw Exception(e.toString().replaceFirst('Exception: ', ''));
    }
  }
}