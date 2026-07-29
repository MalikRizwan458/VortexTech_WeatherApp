import 'package:flutter/material.dart';
import 'package:weatherapp/cores/theme/app_theme.dart';

import 'routes/app_routes.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Weather App",

      // Themes
      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: ThemeMode.system,

      // Initial Screen
      initialRoute: AppRoutes.splash,

      // Routes
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
