// class WeatherModel {
//   // Location details
//   final String locationName;
//   final String country;

//   // Weather details
//   final double temperature;
//   final String condition;
//   final String conditionIcon;

//   // Additional information
//   final int humidity;
//   final double windSpeed;
//   final double feelsLike;

//   // Last update time
//   final String lastUpdated;

//   WeatherModel({
//     required this.locationName,
//     required this.country,
//     required this.temperature,
//     required this.condition,
//     required this.conditionIcon,
//     required this.humidity,
//     required this.windSpeed,
//     required this.feelsLike,
//     required this.lastUpdated,
//   });

//   // Convert JSON response into WeatherModel object
//   factory WeatherModel.fromJson(Map<String, dynamic> json) {
//     return WeatherModel(
//       locationName: json['location']['name'] ?? '',
//       country: json['location']['country'] ?? '',

//       temperature: (json['current']['temp_c'] ?? 0).toDouble(),

//       condition: json['current']['condition']['text'] ?? '',

//       conditionIcon: json['current']['condition']['icon'] ?? '',

//       humidity: json['current']['humidity'] ?? 0,

//       windSpeed: (json['current']['wind_kph'] ?? 0).toDouble(),

//       feelsLike: (json['current']['feelslike_c'] ?? 0).toDouble(),

//       lastUpdated: json['current']['last_updated'] ?? '',
//     );
//   }

//   // Convert WeatherModel object into JSON
//   Map<String, dynamic> toJson() {
//     return {
//       "location": {"name": locationName, "country": country},

//       "current": {
//         "temp_c": temperature,

//         "condition": {"text": condition, "icon": conditionIcon},

//         "humidity": humidity,
//         "wind_kph": windSpeed,
//         "feelslike_c": feelsLike,
//         "last_updated": lastUpdated,
//       },
//     };
//   }
// }

class WeatherModel {
  final String locationName;

  final String country;

  final double temperature;

  final String condition;

  final String conditionIcon;

  final int humidity;

  final double windSpeed;

  final double feelsLike;

  WeatherModel({
    required this.locationName,
    required this.country,
    required this.temperature,
    required this.condition,
    required this.conditionIcon,
    required this.humidity,
    required this.windSpeed,
    required this.feelsLike,
  });

  factory WeatherModel.fromJson(
    Map<String, dynamic> json,
    String city,
    String country,
  ) {
    final current = json["current"];

    return WeatherModel(
      locationName: city,

      country: country,

      temperature: current["temperature_2m"].toDouble(),

      humidity: current["relative_humidity_2m"],

      windSpeed: current["wind_speed_10m"].toDouble(),

      feelsLike: current["apparent_temperature"].toDouble(),

      condition: getWeatherCondition(current["weather_code"]),

      conditionIcon: getWeatherIcon(current["weather_code"]),
    );
  }

  static String getWeatherCondition(int code) {
    switch (code) {
      case 0:
        return "Clear Sky";

      case 1:
      case 2:
        return "Partly Cloudy";

      case 3:
        return "Cloudy";

      case 61:
      case 63:
        return "Rain";

      default:
        return "Unknown";
    }
  }

  // static String getWeatherIcon(int code) {
  //   if (code == 0) {
  //     return "☀️";
  //   } else if (code == 61) {
  //     return "🌧️";
  //   } else {
  //     return "☁️";
  //   }
  // }
  static String getWeatherIcon(int code) {
    switch (code) {
      case 0:
        return "☀️";

      case 1:
      case 2:
      case 3:
        return "☁️";

      case 61:
      case 63:
        return "🌧️";

      default:
        return "🌍";
    }
  }
}
