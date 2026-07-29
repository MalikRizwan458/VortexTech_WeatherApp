import 'package:flutter/material.dart';

import '../../data/models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),

      width: screenWidth * 0.9,

      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xffEAF6FF)],

          begin: Alignment.topCenter,

          end: Alignment.bottomCenter,
        ),

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(40),

            blurRadius: 20,

            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          // City Name
          Text(
            weather.locationName,

            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 28,

              fontWeight: FontWeight.bold,

              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 5),

          // Country
          Text(
            weather.country,

            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // Weather Emoji Icon
          Text(
            weather.conditionIcon,

            style: TextStyle(fontSize: screenWidth * 0.18),
          ),

          const SizedBox(height: 10),

          // Temperature
          Text(
            "${weather.temperature.toStringAsFixed(1)}°C",

            style: const TextStyle(
              fontSize: 48,

              fontWeight: FontWeight.bold,

              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 5),

          // Condition
          Text(
            weather.condition,

            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),

          const SizedBox(height: 20),

          const Divider(),

          WeatherDetailRow(
            icon: Icons.thermostat,

            title: "Feels Like",

            value: "${weather.feelsLike.toStringAsFixed(1)}°C",
          ),

          WeatherDetailRow(
            icon: Icons.water_drop,

            title: "Humidity",

            value: "${weather.humidity}%",
          ),

          WeatherDetailRow(
            icon: Icons.air,

            title: "Wind Speed",

            value: "${weather.windSpeed.toStringAsFixed(1)} km/h",
          ),
        ],
      ),
    );
  }
}

// Reusable Weather Information Row

class WeatherDetailRow extends StatelessWidget {
  final IconData icon;

  final String title;

  final String value;

  const WeatherDetailRow({
    super.key,

    required this.icon,

    required this.title,

    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue),

              const SizedBox(width: 10),

              Text(title, style: const TextStyle(fontSize: 16)),
            ],
          ),

          Text(
            value,

            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
