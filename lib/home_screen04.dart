import 'package:flutter/material.dart';

class WeatherCalendarScreen extends StatelessWidget {
  const WeatherCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 App Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.menu),
                  Text(
                    "Weather",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.search),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 Header
              const Text(
                "Partly Cloudly",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "August, 10th 2020",
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.tune),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 Weekly Forecast
              const ForecastRow(
                  day: "Monday",
                  icon: Icons.wb_sunny,
                  temp: "72° / 28°"),
              const ForecastRow(
                  day: "Tuesday",
                  icon: Icons.wb_cloudy,
                  temp: "73° / 27°"),
              const ForecastRow(
                  day: "Wednesday",
                  icon: Icons.cloud,
                  temp: "73° / 26°"),
              const ForecastRow(
                  day: "Thursday",
                  icon: Icons.grain,
                  temp: "73° / 22°"),
              const ForecastRow(
                  day: "Friday",
                  icon: Icons.grain,
                  temp: "73° / 25°"),
              const ForecastRow(
                  day: "Saturday",
                  icon: Icons.grain,
                  temp: "68° / 22°"),

              const SizedBox(height: 30),

              /// 🔹 Calendar Section
              const Text(
                "Calendar",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              /// 🔹 Calendar Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.wb_cloudy, color: Colors.orange),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Partly Cloudy",
                              style: TextStyle(color: Colors.grey)),
                          Text("72° f",
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: const [
                      Text("August",
                          style: TextStyle(color: Colors.grey)),
                      Text("2020",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 Days Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  DayLabel("MO"),
                  DayLabel("TU"),
                  DayLabel("WE"),
                  DayLabel("TH"),
                  DayLabel("FR"),
                  DayLabel("SA"),
                  DayLabel("SU"),
                ],
              ),

              const SizedBox(height: 10),

              /// 🔹 Dates Grid
              Wrap(
                spacing: 18,
                runSpacing: 16,
                children: List.generate(20, (index) {
                  int date = index + 1;
                  bool selected = date == 13;

                  return Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                      selected ? Colors.blue : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      "$date",
                      style: TextStyle(
                        color:
                        selected ? Colors.white : Colors.black,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🔹 Forecast Row Widget
class ForecastRow extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const ForecastRow({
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
              Text(day, style: const TextStyle(fontSize: 16)),
            ],
          ),
          Text(
            temp,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Day Label Widget
class DayLabel extends StatelessWidget {
  final String text;
  const DayLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
          fontWeight: FontWeight.w600, color: Colors.grey),
    );
  }
}

