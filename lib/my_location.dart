import 'package:flutter/material.dart';
import 'custom_widgets.dart';

class MyLocation extends StatelessWidget {
  const MyLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back_ios, color: AppColors.black, size: 18),
        title: const Text("My Location", style: AppTextStyles.heading),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            AppBoxes.topWeatherCard(
              child: Row(
                children: [
                  const Icon(Icons.cloud, color: AppColors.white, size: 38),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Liverpool, United Kingdom", style: AppTextStyles.cardTitle),
                      const SizedBox(height: 4),
                      Text("Partly Cloudy", style: AppTextStyles.cardSubTitle),
                    ],
                  ),
                  const Spacer(),
                  Text("32°", style: AppTextStyles.cardTemp),
                ],
              ),
            ),
            const SizedBox(height: 30),
            _todayInfoSection(),
            const SizedBox(height: 32),
            _windSection(),
            const SizedBox(height: 32),
            _sunConditionSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _todayInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Today info", style: AppTextStyles.heading),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppBoxes.dayText("Yesterday"),
            AppBoxes.dayPill("Today"),
            AppBoxes.dayText("Tomorrow"),
          ],
        ),
        const SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            HourItem(time: "2 PM", icon: Icons.wb_sunny, temp: "28°"),
            HourItem(time: "3 PM", icon: Icons.wb_cloudy, temp: "27°"),
            HourItem(time: "4 PM", icon: Icons.cloud, temp: "26°"),
            HourItem(time: "5 PM", icon: Icons.thunderstorm, temp: "22°"),
            HourItem(time: "6 PM", icon: Icons.beach_access, temp: "25°"),
          ],
        ),
      ],
    );
  }

  Widget _windSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Wind", style: AppTextStyles.heading),
        const SizedBox(height: 16),
        Text("Conditions", style: AppTextStyles.subHeadingSmall),
        const SizedBox(height: 6),
        const Text("Pressure", style: AppTextStyles.subHeading),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            WeatherInfoItem(icon: Icons.air, title: "Wind", value: "124 mp/h"),
            WeatherInfoItem(icon: Icons.speed, title: "Barrometer", value: "972 mBar"),
          ],
        ),
      ],
    );
  }

  Widget _sunConditionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Sun condition", style: AppTextStyles.heading),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Conditions\nSun", style: AppTextStyles.subHeading),
            Text("UV index\n0.3", style: AppTextStyles.subHeading, textAlign: TextAlign.right),
          ],
        ),
      ],
    );
  }
}
