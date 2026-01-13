import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Adjust this import if your model is in a different location

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a realistic JSON response to a Weather model', () {
      // 1. Setup: A realistic JSON response sample from OpenWeatherMap API for Manila
      final jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 29.94,
          "feels_like": 35.94,
          "temp_min": 29.44,
          "temp_max": 30.56,
          "pressure": 1010,
          "humidity": 79
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.6,
          "deg": 130
        },
        "clouds": {
          "all": 75
        },
        "dt": 1661834400,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1661809228,
          "sunset": 1661853871
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 2. Action: Decode the JSON string and create a Weather object
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert: Verify that the object's properties match the JSON data
      // FIX: Changed `cityName` to `city` to match the updated model.
      expect(weather.city, 'Manila');
      expect(weather.temperature, 29.94);
      // FIX: Added the missing check for `mainCondition`.
      expect(weather.mainCondition, 'Clouds');
      expect(weather.description, 'broken clouds');
      expect(weather.humidity, 79);
      expect(weather.windSpeed, 3.6);
      expect(weather.country, 'PH');
    });
  });
}
