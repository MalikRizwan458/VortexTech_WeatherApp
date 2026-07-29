// import 'dart:async';
// import 'dart:convert';

// import 'package:http/http.dart' as http;

// import '../models/weather_model.dart';

// class WeatherService {
//   // Weather API URL
//   final String baseUrl = "https://api.weatherapi.com/v1/current.json";

//   // Your Weather API Key
//   final String apiKey = "203ea66be8f07dcd33b10d48f21dfda7";

//   // Fetch weather data by city name
//   Future<WeatherModel> getWeather(String city) async {
//     try {
//       // Create API URL with query parameters
//       final url = Uri.parse("$baseUrl?key=$apiKey&q=$city&aqi=no");

//       // Send GET request with timeout
//       final response = await http.get(url).timeout(const Duration(seconds: 10));

//       // Check successful response
//       if (response.statusCode == 200) {
//         // Convert JSON string to Map
//         final data = jsonDecode(response.body);

//         // Convert JSON into WeatherModel
//         return WeatherModel.fromJson(data);
//       }
//       // Invalid city or API error
//       else if (response.statusCode == 400) {
//         throw Exception("Invalid city name. Please enter a valid city.");
//       }
//       // Other server errors
//       else {
//         throw Exception("Failed to fetch weather data.");
//       }
//     }
//     // No internet connection
//     on http.ClientException {
//       throw Exception("No internet connection. Check your network.");
//     }
//     // Request timeout
//     on TimeoutException {
//       throw Exception("Request timeout. Please try again.");
//     }
//     // Handle all other errors
//     catch (e) {
//       throw Exception(e.toString());
//     }
//   }
// }

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weatherapp/data/models/forecast_model.dart';

import '../models/weather_model.dart';

class WeatherService {
  // Search city coordinates
  Future<Map<String, dynamic>> getCityLocation(String city) async {
    final url = Uri.parse(
      "https://geocoding-api.open-meteo.com/v1/search"
      "?name=$city&count=1&language=en&format=json",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["results"] != null) {
        return data["results"][0];
      } else {
        throw Exception("City not found");
      }
    } else {
      throw Exception("Failed to find location");
    }
  }

  // Get Weather Data

  Future<WeatherModel> getWeather(String city) async {
    try {
      // Step 1
      final location = await getCityLocation(city);

      final latitude = location["latitude"];

      final longitude = location["longitude"];

      // Step 2

      final url = Uri.parse(
        "https://api.open-meteo.com/v1/forecast"
        "?latitude=$latitude"
        "&longitude=$longitude"
        "&current="
        "temperature_2m,"
        "relative_humidity_2m,"
        "apparent_temperature,"
        "wind_speed_10m,"
        "weather_code",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return WeatherModel.fromJson(data, city, location["country"]);
      } else {
        throw Exception("Weather fetch failed");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // function for 7 day forcast
  Future<List<ForecastModel>> getForecast(
    double latitude,

    double longitude,
  ) async {
    final url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast"
      "?latitude=$latitude"
      "&longitude=$longitude"
      "&daily="
      "temperature_2m_max,"
      "temperature_2m_min,"
      "weathercode,"
      "precipitation_probability_max",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final daily = data["daily"];

      List<ForecastModel> forecast = [];

      for (int i = 0; i < 7; i++) {
        forecast.add(ForecastModel.fromJson(daily, i));
      }

      return forecast;
    } else {
      throw Exception("Forecast loading failed");
    }
  }
}
