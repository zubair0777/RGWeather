class Weather {
  final int id;
  final String cityName;
  final String description;
  final double temperature;
  final int humidity;
  final int sunrise;
  final int sunset;
  final double windSpeed;

  Weather({
    required this.id,
    required this.cityName,
    required this.description,
    required this.temperature,
    required this.humidity,
    required this.sunrise,
    required this.sunset,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      id: json['weather'][0]['id'],
      cityName: json['name'],
      description: json['weather'][0]['description'],
      temperature: json['main']['temp'] - 273.15,
      humidity: json['main']['humidity'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}
