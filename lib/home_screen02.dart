import 'package:flutter/material.dart';
import 'home_screen03.dart';
class WeatherScreen2 extends StatelessWidget {
  const WeatherScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 App Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.menu, size: 26),
                  Text(
                    "Weather",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.search, size: 26),
                ],
              ),

              const SizedBox(height: 25),

              /// 🔹 Current Status
              const Text(
                "Partly Cloudly",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "August, 10th 2020",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 25),

              /// 🔹 Hourly Weather
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  HourItem(time: "2 PM", icon: Icons.wb_sunny, temp: "72°F"),
                  HourItem(time: "3 PM", icon: Icons.wb_cloudy, temp: "70°F"),
                  HourItem(time: "4 PM", icon: Icons.cloud, temp: "69°F"),
                  HourItem(time: "5 PM", icon: Icons.cloud, temp: "75°F"),
                  HourItem(time: "6 PM", icon: Icons.grain, temp: "76°F"),
                ],
              ),

              const SizedBox(height: 35),

              /// 🔹 Forecast Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Forecast",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  /// ✅ ICON CLICK NAVIGATION
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WeatherDetailScreen(),
                        ),
                      );
                    },
                    child: const Icon(Icons.tune),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              const Text(
                "Partly Cloudly",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "August, 10th 2020",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 Weekly Forecast
              const ForecastItem(
                  day: "Monday", icon: Icons.wb_sunny, temp: "72° / 28°"),
              const ForecastItem(
                  day: "Tuesday", icon: Icons.wb_cloudy, temp: "73° / 27°"),
              const ForecastItem(
                  day: "Wednesday", icon: Icons.cloud, temp: "73° / 26°"),
              const ForecastItem(
                  day: "Thursday", icon: Icons.grain, temp: "73° / 22°"),
              const ForecastItem(
                  day: "Friday", icon: Icons.grain, temp: "73° / 25°"),
              const ForecastItem(
                  day: "Saturday", icon: Icons.grain, temp: "68° / 22°"),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= NEXT SCREEN ================= */
class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Filter")),
      body: const Center(
        child: Text(
          "Filter Screen Opened ✅",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

/* ================= REUSABLE WIDGETS ================= */
class HourItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const HourItem({
    super.key,
    required this.time,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(time, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 6),
        Icon(icon, color: Colors.orange, size: 28),
        const SizedBox(height: 6),
        Text(
          temp,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class ForecastItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const ForecastItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.orange),
              const SizedBox(width: 12),
              Text(
                day,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          Text(
            temp,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
