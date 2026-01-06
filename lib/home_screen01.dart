import 'package:flutter/material.dart';

import 'home_screen02.dart';


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool _navigated = false; // prevent multiple navigation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      /// Drawer
      drawer: const HomeDrawer(),

      /// AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: Builder(
          builder: (context) => GestureDetector(
            onTap: () {
              Scaffold.of(context).openDrawer();
            },
            child: const Icon(Icons.menu, color: Colors.black),
          ),
        ),
        title: const Text(
          "Berlin, Germany",
          style: TextStyle(color: Colors.black),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.black),
          )
        ],
      ),

      /// BODY WITH SCROLL DETECTION
      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 40 &&
                !_navigated) {
              _navigated = true;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WeatherScreen2(),
                ),
              ).then((_) {
                _navigated = false;
              });
            }
          }
          return true;
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Weather Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4A7DFF), Color(0xFF76A6FF)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Chance of rain 60%",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Partly Cloudy",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "Washington DC, USA",
                              style: TextStyle(color: Colors.white70),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "72°F",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Icon(Icons.cloud,
                            size: 60, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        WeatherInfo(icon: Icons.water_drop, value: "10%"),
                        WeatherInfo(icon: Icons.wb_sunny, value: "0.5"),
                        WeatherInfo(icon: Icons.air, value: "124 mp/h"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// News
              const Text(
                "News",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Here’s what to expect from Tuesday weather forecast",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                "14 minutes ago · WC Channel",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),

              /// Forecast
              const Text(
                "Forecast",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "August, 10th 2020",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ForecastItem(
                        time: "2 PM", temp: "72°F", icon: Icons.wb_sunny),
                    ForecastItem(
                        time: "3 PM", temp: "70°F", icon: Icons.wb_cloudy),
                    ForecastItem(
                        time: "4 PM", temp: "68°F", icon: Icons.cloud),
                    ForecastItem(
                        time: "5 PM", temp: "75°F", icon: Icons.cloud),
                    ForecastItem(
                        time: "6 PM", temp: "73°F", icon: Icons.grain),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              const Center(
                child: Icon(Icons.keyboard_arrow_up,
                    size: 32, color: Colors.grey),
              ),
              const Center(
                child: Text(
                  "Swipe up for details",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



/* ================= DRAWER ================= */

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blue,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("Current location",
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 16),
              Text("Berlin, Germany",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("Settings",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= REUSABLE WIDGETS ================= */

class WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String value;

  const WeatherInfo({super.key, required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: 6),
        Text(value, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

class ForecastItem extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;

  const ForecastItem(
      {super.key,
        required this.time,
        required this.temp,
        required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          Icon(icon, color: Colors.blue),
          const SizedBox(height: 6),
          Text(temp, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
