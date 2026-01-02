import 'package:flutter/material.dart';
import 'custom_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isCelsius = true;
  bool isMiles = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyBackground,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0.5,
        leading: const BackButton(color: AppColors.black),
        title: const Text('Settings', style: AppTextStyles.heading),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          AppBoxes.sectionHeader('Units'),
          AppBoxes.unitRow(
            title: 'Weather',
            left: 'C',
            right: 'F',
            value: isCelsius,
            onChanged: (v) => setState(() => isCelsius = v),
          ),
          AppBoxes.unitRow(
            title: 'Wind',
            left: 'Mil',
            right: 'Km',
            value: isMiles,
            onChanged: (v) => setState(() => isMiles = v),
          ),
          const SizedBox(height: 24),
          AppBoxes.sectionHeader('Apps'),
          AppBoxes.listItem(Icons.settings, 'WeatherPro', subtitle: ''),
          AppBoxes.listItem(Icons.info_outline, 'About Weather app', subtitle: ''),
          AppBoxes.listItem(Icons.share, 'Share', subtitle: ''),
          AppBoxes.listItem(Icons.group_outlined, 'Join with us', subtitle: ''),
          AppBoxes.listItem(Icons.refresh, 'Mobile data limit', subtitle: ''),
          const SizedBox(height: 24),
          AppBoxes.listItem(Icons.rate_review_outlined, 'Review', subtitle: ''),
          AppBoxes.listItem(Icons.feedback_outlined, 'Feedback', subtitle: 'Tell us about the experience with the app'),
        ],
      ),
    );
  }
}
