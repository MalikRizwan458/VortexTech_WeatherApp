import 'package:flutter/material.dart';
import 'package:weatherapp/data/models/forecast_model.dart';

class ForecastCard extends StatelessWidget {
  final ForecastModel forecast;

  const ForecastCard({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,

      margin: const EdgeInsets.only(right: 12),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: const Color.fromARGB(31, 62, 58, 58),
          ),
        ],
      ),

      child: Column(
        children: [
          Text(
            forecast.formattedDate,

            textAlign: TextAlign.center,

            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),

          Text(forecast.icon, style: const TextStyle(fontSize: 35)),

          Text(
            "${forecast.maxTemperature}°C",

            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          Text(
            "${forecast.rainProbability}% Rain",

            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
