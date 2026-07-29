import 'package:flutter/material.dart';
import 'package:weatherapp/cores/services/location_service.dart';
import 'package:weatherapp/data/apis/weather_service.dart';
import 'package:weatherapp/data/models/forecast_model.dart';

import '../data/models/weather_model.dart';

class WeatherProvider extends ChangeNotifier {
  // Weather data object
  WeatherModel? weather;

  // Loading state
  bool isLoading = false;

  // Error message
  String error = "";

  // 7 day forcast object list
  List<ForecastModel> forecast = [];

  // Weather Service object
  final WeatherService _weatherService = WeatherService();

  // location service object
  final LocationService locationService = LocationService();

  // current location fecth
  Future<void> fetchCurrentLocationWeather() async {
    try {
      isLoading = true;
      notifyListeners();

      final position = await locationService.getCurrentLocation();

      final city = await locationService.getCityName(
        position.latitude,
        position.longitude,
      );

      await fetchWeather(city);
      print("Calling Forecast API");
      // Load 7 day forecast
      await fetchForecast(position.latitude, position.longitude);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;

      notifyListeners();
    }
  }

  // fetch forcast
  Future<void> fetchForecast(double lat, double lon) async {
    try {
      forecast = await _weatherService.getForecast(lat, lon);

      print("Forecast Loaded: ${forecast.length}");

      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  // Fetch weather data
  Future<void> fetchWeather(String city) async {
    try {
      // Start loading
      isLoading = true;

      // Clear previous errors
      error = "";

      // Update UI
      notifyListeners();

      // Get weather from API
      weather = await _weatherService.getWeather(city);

      // Stop loading
      isLoading = false;

      // Update UI with new data
      notifyListeners();
    } catch (e) {
      // Stop loading if error occurs
      isLoading = false;

      // Store error message
      error = e.toString();

      // Remove "Exception:" text
      error = error.replaceAll("Exception:", "");

      // Update UI with error
      notifyListeners();
    }
  }
}
