import 'package:flutter/material.dart';
import 'package:weather_app/search_city.dart';
class AddCityScreen extends StatelessWidget {
  const AddCityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            /// TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Icon(Icons.arrow_back_ios_new, size: 20),
                  Spacer(),
                  Text(
                    "Add City",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// SEARCH FIELD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  autofocus: true,
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: "Enter cities",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (value) {
                    // Navigation on Enter / Submit
                    if (value.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// CITY LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 16),
                children: const [
                  CityItem(
                    icon: Icons.wb_cloudy,
                    color: Colors.orange,
                  ),
                  CityItem(
                    icon: Icons.cloud,
                    color: Colors.blue,
                  ),
                  CityItem(
                    icon: Icons.wb_sunny,
                    color: Colors.orange,
                  ),
                  CityItem(
                    icon: Icons.wb_cloudy_outlined,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= CITY ITEM ================= */
class CityItem extends StatelessWidget {
  final IconData icon;
  final Color color;

  const CityItem({
    super.key,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          const Icon(
            Icons.location_on,
            color: Color(0xFF2D2F5F),
            size: 22,
          ),
          const SizedBox(width: 12),

          /// CITY INFO
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Kreuzberg",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "Berlin, Germany",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),

          const Spacer(),

          /// WEATHER ICON
          Icon(
            icon,
            size: 28,
            color: color,
          ),
        ],
      ),
    );
  }
}


