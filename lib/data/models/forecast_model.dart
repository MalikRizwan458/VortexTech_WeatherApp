import 'package:intl/intl.dart';

class ForecastModel {
  final String date;

  final double maxTemperature;

  final double minTemperature;

  final int rainProbability;

  final String condition;

  final String icon;

  ForecastModel({
    required this.date,

    required this.maxTemperature,

    required this.minTemperature,

    required this.rainProbability,

    required this.condition,

    required this.icon,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json, int index) {
    return ForecastModel(
      date: json["time"][index],

      maxTemperature: json["temperature_2m_max"][index].toDouble(),

      minTemperature: json["temperature_2m_min"][index].toDouble(),

      rainProbability: json["precipitation_probability_max"][index],

      condition: getCondition(json["weathercode"][index]),

      icon: getIcon(json["weathercode"][index]),
    );
  }

  static String getCondition(int code) {
    switch (code) {
      case 0:
        return "Sunny";

      case 1:
      case 2:
      case 3:
        return "Cloudy";

      case 61:
      case 63:
        return "Rain";

      default:
        return "Unknown";
    }
  }

  static String getIcon(int code) {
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

  String get formattedDate {
    final parsedDate = DateTime.parse(date);

    final today = DateTime.now();

    final difference =
        parsedDate
            .difference(DateTime(today.year, today.month, today.day))
            .inDays;

    if (difference == 0) {
      return "Today";
    } else if (difference == 1) {
      return "Tomorrow";
    } else {
      return DateFormat("EEE, MMM d").format(parsedDate);
    }
  }
}
