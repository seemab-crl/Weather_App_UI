import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'details_screen.dart';

class WeatherCalendarScreen extends StatefulWidget {
  const WeatherCalendarScreen({super.key});

  @override
  State<WeatherCalendarScreen> createState() =>
      _WeatherCalendarScreenState();
}

class _WeatherCalendarScreenState extends State<WeatherCalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  bool _navigated = false; // prevent multiple navigation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            // 👇 bottom reached
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 20 &&
                !_navigated) {
              _navigated = true;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DetailsScreen(),
                ),
              ).then((_) {
                _navigated = false; // reset on back
              });
            }
          }
          return false;
        },

        child: SingleChildScrollView(
          padding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 🔹 TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.menu),
                  Text(
                    "Weather",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.search),
                ],
              ),

              const SizedBox(height: 25),

              /// 🔹 HEADER
              const Text(
                "Partly Cloudy",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 6),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "August, 10th 2020",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.tune),
                ],
              ),

              const SizedBox(height: 25),

              /// 🔹 WEEKLY FORECAST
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

              const SizedBox(height: 35),

              /// 🔹 CALENDAR TITLE
              const Text(
                "Calendar",
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              /// 🔹 CALENDAR
              TableCalendar(
                firstDay: DateTime.utc(2015, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,

                selectedDayPredicate: (day) =>
                    isSameDay(_selectedDay, day),

                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },

                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: const BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  outsideDaysVisible: false,
                ),

                headerStyle: const HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                ),
              ),

              const SizedBox(height: 40),

              /// 🔹 HINT (UX)
              const Center(
                child: Text(
                  "Scroll down to see details 👇",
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

/// ================= FORECAST ROW =================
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
