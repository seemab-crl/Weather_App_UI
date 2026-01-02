import 'package:flutter/material.dart';
import 'custom_widgets.dart';

class NewsDetailScreen extends StatelessWidget {
  const NewsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        leading: const Icon(Icons.arrow_back_ios, color: AppColors.black, size: 18),
        centerTitle: true,
        title: const Text("News", style: AppTextStyles.heading),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.more_horiz, color: AppColors.black),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            AppBoxes.imageGrid(),
            const SizedBox(height: 20),
            Row(
              children: [
                Text("WC Channel", style: AppTextStyles.linkText),
                const SizedBox(width: 8),
                Text("• 14 minutes ago", style: AppTextStyles.subHeadingSmall),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "Here’s what to expect from\nTuesday weather forecast",
              style: AppTextStyles.heading,
            ),
            const SizedBox(height: 14),
            Text(
              "The contrast and colors employed when designing user interface elements can have a huge impact on their accessibility to all end-users. Relying solely on color distinctions limits the ability of color blind individuals to use your product. Using light and dark colors combined with techniques such as cross-hatching to differentiate part of the interface make it more accessible for users with vision issues. This design mentality can result in more interesting and usable interfaces for all of your users.\n\nNature and art are resources for color inspiration in UI concepts that you would be wise to use.",
              style: AppTextStyles.contentText,
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Weather News", style: AppTextStyles.subHeading),
                Row(
                  children: [
                    Icon(Icons.share_outlined, size: 18, color: Colors.grey),
                    SizedBox(width: 6),
                    Text("Share it", style: TextStyle(color: Colors.grey)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
