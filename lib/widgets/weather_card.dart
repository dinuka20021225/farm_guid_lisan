import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class WeatherCard extends StatefulWidget {
  const WeatherCard({super.key});

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  final formattedDate = DateFormat('MMM d').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3, // Compact height
      width: screenWidth, // Full width
      child: Stack(
        children: [
          // Background Card
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [AppColors.green1.withOpacity(0.9), AppColors.green2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Positioned Lottie Animation (right side, slightly overflowing)
          Positioned(
            right: -20,
            bottom: -10,
            child: LottieBuilder.asset(
              "lib/assets/Raining.json",
              width: 200,
              fit: BoxFit.cover,
            ),
          ),
          // Text Information
          Positioned(
            left: 20,
            top: 20,
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Date and location
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formattedDate,
                      style: AppTextstyle.title1.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.white70, size: 18),
                        const SizedBox(width: 3),
                        Text(
                          "Kurunagala",
                          style:
                              AppTextstyle.body.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
                // Temperature & condition
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "30°C",
                      style: AppTextstyle.title1.copyWith(
                        color: Colors.white,
                        fontSize: 39,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Rainy",
                      style: AppTextstyle.title2.copyWith(
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
