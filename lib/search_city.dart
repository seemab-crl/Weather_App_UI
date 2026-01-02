import 'package:flutter/material.dart';
import 'custom_widgets.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Icon(Icons.arrow_back),
                  Spacer(),
                  Text("Search", style: AppTextStyles.heading),
                  Spacer(),
                  Icon(Icons.more_horiz),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppBoxes.searchBar(placeholder: "Enter cities"),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                width: double.infinity,
                color: AppColors.mapPlaceholder,
                alignment: Alignment.center,
                child: const Text("Map View", style: AppTextStyles.subHeading),
              ),
            ),
            AppBoxes.bottomCityCard(),
          ],
        ),
      ),
    );
  }
}
