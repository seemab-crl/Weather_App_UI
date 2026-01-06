import 'package:flutter/material.dart';

import 'news.dart';

class MyLocation extends StatelessWidget {
  const MyLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        // Swipe UP detection
        if (details.primaryVelocity != null &&
            details.primaryVelocity! < 0) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NewsDetailScreen(),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "My Location",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              /// WEATHER CARD
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff5b86e5), Color(0xff6dd5fa)],
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.cloud,
                        color: Colors.white, size: 42),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Liverpool, United Kingdom",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 4),
                        Text("Partly Cloudy",
                            style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      "32°",
                      style: TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text("Today info",
                  style:
                  TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  HourItem("2 PM", Icons.wb_sunny, "28°"),
                  HourItem("3 PM", Icons.wb_cloudy, "27°"),
                  HourItem("4 PM", Icons.cloud, "26°"),
                  HourItem("5 PM", Icons.thunderstorm, "22°"),
                  HourItem("6 PM", Icons.beach_access, "25°"),
                ],
              ),

              const Spacer(),

              /// SWIPE INDICATOR
              const Center(
                child: Icon(Icons.keyboard_arrow_up,
                    size: 40, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  "Swipe up for next screen",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

/// ================= COMPONENTS =================
class HourItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const HourItem(this.time, this.icon, this.temp, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(time,
            style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 8),
        Icon(icon, color: const Color(0xff5b86e5)),
        const SizedBox(height: 6),
        Text(temp,
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 14)),
      ],
    );
  }
}
