// lib/models/weather.dart

class Weather {
  final String city;
  final String country;
  final double temperature;
  final String mainCondition;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.country,
    required this.temperature,
    required this.mainCondition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'],
      country: json['sys']['country'],
      temperature: (json['main']['temp'] as num).toDouble(),
      mainCondition: json['weather'][0]['main'],
      description: json['weather'][0]['description'], // <-- PARSE FROM JSON
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}
