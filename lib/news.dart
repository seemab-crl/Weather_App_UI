import 'package:flutter/material.dart';
import 'package:weather_app/settings.dart';

class NewsDetailScreen extends StatefulWidget {
  const NewsDetailScreen({super.key});

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  bool _navigated = false;

  void _goToSettings(BuildContext context) {
    if (_navigated) return;
    _navigated = true;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    ).then((_) {
      _navigated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(
          Icons.arrow_back_ios,
          color: Colors.black,
          size: 18,
        ),
        centerTitle: true,
        title: const Text(
          "News",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          // 🔼 TOP overscroll
          if (notification is OverscrollNotification &&
              notification.overscroll < 0) {
            _goToSettings(context);
          }

          // 🔽 BOTTOM reached
          if (notification is ScrollUpdateNotification) {
            if (notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 10) {
              _goToSettings(context);
            }
          }
          return true;
        },

        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              /// Image
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(child: Icon(Icons.image, size: 60)),
              ),

              const SizedBox(height: 20),

              Row(
                children: const [
                  Text(
                    "WC Channel",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    "• 14 minutes ago",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              const Text(
                "Here’s what to expect from\nTuesday weather forecast",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 14),

              const Text(
                "The contrast and colors employed when"
                    " designing user interface elements can have a "
                    "huge impact on their accessibility to all"
                    " end-users. Relying solely on color distinctions "
                    "limits the ability of color blind individuals to use"
                    " your product. Using light and dark colors "
                    "combined with techniques such as"
                    " cross-hatching to differentiate part of"
                    " the interface make it more accessible for users"
                    " with vision issues. This design mentality can"
                    " result in more interesting and usable"
                    " interfaces for all of your users.\n\n",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
