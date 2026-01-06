import 'package:flutter/material.dart';

import 'my_location.dart';
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    // Scroll listener
    _scrollController.addListener(() {
      if (!_navigated &&
          _scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent) {
        _navigated = true; // Prevent multiple navigations
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const MyLocation()));
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),

            /// TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: const [
                  Icon(Icons.arrow_back, size: 24),
                  Spacer(),
                  Text(
                    "Search",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87),
                  ),
                  Spacer(),
                  Icon(Icons.more_horiz, size: 24),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: "Enter cities",
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                  ),
                  textInputAction: TextInputAction.search,
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// SCROLLABLE CONTENT
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    /// MAP PLACEHOLDER
                    Container(
                      width: double.infinity,
                      height: 400, // map height
                      color: const Color(0xFFE5E5E5),
                      child: const Center(
                        child: Text(
                          "Map View",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// BOTTOM CARD
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            /// LOCATION
                            const Icon(Icons.location_on,
                                color: Colors.black87, size: 28),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Park Slope",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "New York, USA",
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 12),
                                ),
                              ],
                            ),
                            const Spacer(),

                            /// WEATHER ICON + TEMP
                            Column(
                              children: const [
                                Icon(Icons.wb_sunny,
                                    color: Colors.orange, size: 28),
                                SizedBox(height: 4),
                                Text(
                                  "72°",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// LONGITUDE + WIND INFO
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: Expanded(
                        child: Row(
                          children: const [
                            Text(
                              "Longitude & Latitude: 52.498611, 13.406889",
                              style: TextStyle(color: Colors.grey, fontSize:10),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              "Wind: 134 mp/h",
                              style: TextStyle(color: Colors.grey, fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 50), // extra space for scroll
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

