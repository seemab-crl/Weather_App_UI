import 'package:flutter/material.dart';

import 'add_city.dart';
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          // swipe sensitivity
          if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
            // swipe right
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddCityScreen()),
            );
          }
        },
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF5C8DFF),
                Color(0xFF7EB3FF),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 16),

                /// Top bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: const [
                      Icon(Icons.arrow_back, color: Colors.white),
                      Spacer(),
                      Text(
                        "Berlin, Germany",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                /// Weather icon
                const Icon(
                  Icons.cloud,
                  size: 120,
                  color: Colors.white,
                ),

                const SizedBox(height: 12),

                const Text(
                  "Partly Cloudy",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Tuesday, 24 August 2020",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 24),

                /// Bottom card
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Tabs
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _tab("Yesterday", false),
                              _tab("Today", true),
                              _tab("Tomorrow", false),
                            ],
                          ),

                          const SizedBox(height: 20),

                          /// Hourly forecast
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              _HourItem("2 PM", Icons.wb_sunny, "28°"),
                              _HourItem("3 PM", Icons.cloud, "27°"),
                              _HourItem("4 PM", Icons.cloud, "26°"),
                              _HourItem("5 PM", Icons.cloudy_snowing, "22°"),
                              _HourItem("6 PM", Icons.cloudy_snowing, "25°"),
                            ],
                          ),

                          const SizedBox(height: 30),

                          const Text(
                            "Details",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// Details grid
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 3,
                            children: const [
                              _DetailItem(Icons.thermostat, "72°", "Fahrenheit"),
                              _DetailItem(Icons.air, "134 mp/h", "Pressure"),
                              _DetailItem(Icons.wb_sunny, "0.2", "UV Index"),
                              _DetailItem(Icons.water_drop, "48%", "Humidity"),
                            ],
                          ),

                          const SizedBox(height: 30),

                          const Text(
                            "Tips",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: const [
                              Icon(Icons.auto_awesome, color: Colors.orange),
                              SizedBox(width: 8),
                              Text(
                                "Its ok to hangout with your friend!",
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _tab(String title, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF5C8DFF) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: active ? Colors.white : Colors.black54,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HourItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const _HourItem(this.time, this.icon, this.temp);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(time, style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 6),
        Icon(icon, color: Colors.orange),
        const SizedBox(height: 6),
        Text(temp, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _DetailItem(this.icon, this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

