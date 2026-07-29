import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weatherapp/cores/widgets/forecast_card.dart';
import 'package:weatherapp/data/models/weather_model.dart';
import 'package:weatherapp/providers/weather_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController cityController = TextEditingController();

  @override
  void dispose() {
    cityController.dispose();

    super.dispose();
  }

  // Fetch weather
  void searchWeather() {
    final city = cityController.text.trim();

    if (city.isNotEmpty) {
      Provider.of<WeatherProvider>(context, listen: false).fetchWeather(city);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text("MR Weather App"),

        backgroundColor: Colors.transparent,

        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white, size: 25),
            onPressed: searchWeather,
          ),
          IconButton(
            icon: const Icon(Icons.my_location, color: Colors.white, size: 25),

            onPressed: () {
              Provider.of<WeatherProvider>(
                context,
                listen: false,
              ).fetchCurrentLocationWeather();
            },
          ),
        ],
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff4facfe), Color(0xff00f2fe)],

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              if (cityController.text.isNotEmpty) {
                await Provider.of<WeatherProvider>(
                  context,
                  listen: false,
                ).fetchWeather(cityController.text);
              }
            },

            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),

              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  // Search Box
                  TextField(
                    controller: cityController,

                    decoration: InputDecoration(
                      hintText: "Search City",

                      filled: true,

                      fillColor: Colors.white,

                      prefixIcon: const Icon(Icons.search),

                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),

                        onPressed: searchWeather,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Consumer<WeatherProvider>(
                    builder: (context, provider, child) {
                      // Loading
                      if (provider.isLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      }

                      // Error Message
                      if (provider.error.isNotEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(20),

                          child: Text(
                            provider.error,

                            style: const TextStyle(
                              color: Colors.white,

                              fontSize: 18,
                            ),
                          ),
                        );
                      }

                      // Weather Card
                      if (provider.weather != null) {
                        return WeatherCard(weather: provider.weather!);
                      }

                      return const Text(
                        "Search your city weather",

                        style: TextStyle(color: Colors.white, fontSize: 18),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Weather Card Widget

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),

      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(25),

        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 15)],
      ),

      child: Column(
        children: [
          Text(
            weather.locationName,

            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          Text(weather.country, style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 20),

          // Weather Icon
          Text(weather.conditionIcon, style: const TextStyle(fontSize: 70)),

          Text(
            "${weather.temperature}°C",

            style: const TextStyle(fontSize: 45, fontWeight: FontWeight.bold),
          ),

          Text(weather.condition, style: const TextStyle(fontSize: 20)),

          const Divider(),

          WeatherInfo(
            icon: Icons.thermostat,

            title: "Feels Like",

            value: "${weather.feelsLike}°C",
          ),

          WeatherInfo(
            icon: Icons.water_drop,

            title: "Humidity",

            value: "${weather.humidity}%",
          ),

          WeatherInfo(
            icon: Icons.air,

            title: "Wind Speed",

            value: "${weather.windSpeed} km/h",
          ),
          SizedBox(height: 25),
          Text(
            "Daily Forecast",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 15),
          // forcast card
          Consumer<WeatherProvider>(
            builder: (context, provider, child) {
              return SizedBox(
                height: 170,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: provider.forecast.length,

                  itemBuilder: (context, index) {
                    return ForecastCard(forecast: provider.forecast[index]);
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class WeatherInfo extends StatelessWidget {
  final IconData icon;

  final String title;

  final String value;

  const WeatherInfo({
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
          Row(children: [Icon(icon), const SizedBox(width: 10), Text(title)]),

          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
