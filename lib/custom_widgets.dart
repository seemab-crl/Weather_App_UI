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

  static Color get mapPlaceholder => lightGrey;
  static Color get blue => Colors.blue;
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

  static const TextStyle subHeadingSmall = TextStyle(
    fontSize: 14,
    color: Colors.grey,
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
    color: Colors.grey,
  );

  static const TextStyle infoValue = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const TextStyle cardTemp = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle linkText = TextStyle(
    fontSize: 14,
    color: Colors.blue,
    decoration: TextDecoration.underline,
  );

  static const TextStyle contentText = TextStyle(
    fontSize: 14,
    color: AppColors.darkGrey,
  );

  static const TextStyle greyText = TextStyle(
    fontSize: 13,
    color: Colors.grey,
  );
}

/// ====================== BOXES / CARDS ======================
class AppBoxes {
  /// Top Weather Card
  static Widget topWeatherCard({required Widget child, Gradient? gradient}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient ??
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

  /// Info Card
  static Widget infoCard({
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
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: child,
    );
  }

  /// Placeholder Box
  static Widget placeholderBox({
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

  /// Rounded Pill
  static Widget roundedPill({
    required String text,
    Color bgColor = AppColors.primaryBlue,
    Color textColor = AppColors.white,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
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

  static Widget dayText(String s) {
    return Text(s, style: AppTextStyles.greyText);
  }

  static Widget dayPill(String s) {
    return roundedPill(text: s, bgColor: AppColors.secondaryBlue);
  }

  static Widget imageGrid() {
    return Container(
      height: 100,
      color: AppColors.lightGrey,
      child: const Center(child: Text("Image Grid")),
    );
  }

  static Widget bottomCityCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text("City Info"),
    );
  }

  static Widget searchBar({required String placeholder}) {
    return TextField(
      decoration: InputDecoration(
        hintText: placeholder,
        filled: true,
        fillColor: AppColors.lightGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  static Widget sectionHeader(String s) {
    return Text(s, style: AppTextStyles.heading);
  }

  static Widget unitRow({
    required String title,
    required String left,
    required String right,
    required bool value,
    required void Function(bool v) onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Switch(value: value, onChanged: onChanged),
      ],
    );
  }

  static Widget listItem(
      IconData icon,
      String title, {
        required String subtitle,
      }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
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

/// ====================== WEATHER INFO ITEM ======================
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
