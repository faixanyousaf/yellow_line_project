import 'dart:math';

import 'package:flutter/material.dart';

class DriversViewedWidget extends StatefulWidget {
  const DriversViewedWidget({super.key});

  @override
  State<DriversViewedWidget> createState() => _DriversViewedWidgetState();
}

class _DriversViewedWidgetState extends State<DriversViewedWidget> {
  int number = 0;

  @override
  void initState() {
    Future.delayed(Duration(milliseconds: 500), () {
      generateSequence();
    });
    super.initState();
  }

  void generateSequence() async {
    final random = Random();
    int randomNumber = 4 + random.nextInt(9); // 4 to 12
    for (int i = 1; i <= randomNumber; i++) {
      await Future.delayed(const Duration(milliseconds: 500));
      setState(() {
        number = i;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "${number} drivers viewed your request",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),

          /// Overlapping Avatars
          SizedBox(
            width: 120,
            height: 40,
            child: Stack(
              children: [
                _buildAvatar(
                  "https://randomuser.me/api/portraits/men/1.jpg",
                  0,
                ),
                _buildAvatar(
                  "https://randomuser.me/api/portraits/men/2.jpg",
                  25,
                ),
                _buildAvatar(
                  "https://randomuser.me/api/portraits/men/3.jpg",
                  50,
                ),
                _buildAvatar(
                  "https://randomuser.me/api/portraits/men/4.jpg",
                  75,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(String imageUrl, double left) {
    return Positioned(
      left: left,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: CircleAvatar(
          radius: 16,
          backgroundImage: NetworkImage(imageUrl),
        ),
      ),
    );
  }
}
