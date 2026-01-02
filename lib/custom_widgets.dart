import 'package:flutter/material.dart';

/// ====================== COLORS ======================
class AppColors {
  static const Color primaryBlue = Color(0xFF5B86E5);
  static const Color secondaryBlue = Color(0xFF36D1DC);
  static const Color gradientStart = Color(0xFF4A7DFF);
  static const Color gradientEnd = Color(0xFF76A6FF);
  static const Color lightGrey = Color(0xFFF2F2F2);
  static const Color greyBackground = Color(0xFFF5F7FB);
  static const Color darkGrey = Color(0xFF333333);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color blueText = Colors.blue;
  static const Color orange = Colors.orange;

  static Color? get mapPlaceholder => null;

  static Color? get blue => null;
}

/// ====================== TEXT STYLES ======================
class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const TextStyle subHeading = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.darkGrey,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle cardSubTitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static const TextStyle infoTitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Colors.grey,
  );

  static const TextStyle infoValue = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static TextStyle? get cardTemp => null;

  static TextStyle? get subHeadingSmall => null;

  static TextStyle? get linkText => null;

  static TextStyle? get contentText => null;

  static TopLocationCard({required String location, required String condition, required String temp}) {
  } get greyText => null;
}

/// ====================== BOXES / CARDS ======================
class AppBoxes {
  /// ---------------- Top Weather Card ----------------
  static Container topWeatherCard({required Widget child, Gradient? gradient}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient:
            gradient ??
            const LinearGradient(
              colors: [AppColors.gradientStart, AppColors.gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  /// ---------------- Info Card (Forecast / Wind / Sun) ----------------
  static Container infoCard({
    required Widget child,
    Color? color,
    double radius = 16,
    double padding = 12,
  }) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: color ?? AppColors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: child,
    );
  }

  /// ---------------- Placeholder Box (Map / News / Generic) ----------------
  static Container placeholderBox({
    double height = 120,
    double radius = 14,
    Color? color,
    Widget? child,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: color ?? AppColors.lightGrey,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child ?? const SizedBox(),
    );
  }

  /// ---------------- Rounded Pill ----------------
  static Container roundedPill({
    required String text,
    Color bgColor = AppColors.primaryBlue,
    Color textColor = AppColors.white,
    double horizontalPadding = 22,
    double verticalPadding = 8,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static dayText(String s) {}

  static dayPill(String s) {}

  static imageGrid() {}

  static bottomCityCard() {}

  static searchBar({required String placeholder}) {}

  static sectionHeader(String s) {}

  static unitRow({required String title, required String left, required String right, required bool value, required void Function(dynamic v) onChanged}) {}

  static listItem(IconData settings, String s, {required String subtitle}) {}
}

/// ====================== HOUR ITEM ======================
class HourItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;

  const HourItem({
    super.key,
    required this.time,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 8),
        Icon(icon, color: AppColors.orange, size: 26),
        const SizedBox(height: 8),
        Text(temp, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

/// ====================== WEATHER INFO ITEM (Icon + Value) ======================
class WeatherInfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const WeatherInfoItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 30, color: AppColors.primaryBlue),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.infoTitle),
            const SizedBox(height: 4),
            Text(value, style: AppTextStyles.infoValue),
          ],
        ),
      ],
    );
  }
}
