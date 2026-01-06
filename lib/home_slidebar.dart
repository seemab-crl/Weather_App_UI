import 'package:flutter/material.dart';
import 'custom_widgets.dart';
import 'home_screen01.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque, // full area clickable
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WeatherScreen()),
        );
      },
      child: Drawer(
        backgroundColor: Colors.blue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Current location",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                _drawerLocationItem(Icons.location_on, "Berlin, Germany", true),
                const SizedBox(height: 30),
                Row(
                  children: const [
                    Icon(Icons.add_circle_outline, color: Colors.yellow),
                    SizedBox(width: 10),
                    Text(
                      "Add Location",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _drawerLocationItem(Icons.location_on_outlined, "Berlin, Germany"),
                _drawerLocationItem(Icons.location_on_outlined, "Liverpool, UK"),
                _drawerLocationItem(Icons.location_on_outlined, "Washington, USA"),
                const Spacer(),
                const Text(
                  "Settings",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                const Text("Share this app", style: TextStyle(color: Colors.white)),
                const SizedBox(height: 16),
                const Text("Rate this app", style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _drawerLocationItem(IconData icon, String text, [bool bold = false]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
