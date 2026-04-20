import 'package:flutter/material.dart';
import 'package:wrd_app/core/themes/theme_app.dart';
import 'package:wrd_app/screens/time/widgets/time_formatter.dart';

// A card used on the home screen to display the next prayer.
// It shows the prayer name and the remaining time.
// Gives the user a quick view of the upcoming prayer.

class NextPrayerCard extends StatelessWidget {
  final String prayerName;
  final Duration remaining;

  const NextPrayerCard({
    super.key,
    required this.prayerName,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = Theme.of(context).brightness == Brightness.dark
        ? AppTheme.darkGradient
        : AppTheme.lightGradient;

    final textColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.white70
        : Colors.black87;

    return Container(
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: gradient,
        image: const DecorationImage(
          image: AssetImage("assets/Mosque_3.jpg"),
          fit: BoxFit.cover,
          alignment: Alignment.bottomCenter,
          opacity: 0.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "الصلاة القادمة",
            style: TextStyle(fontSize: 16, color: textColor),
          ),

          const SizedBox(height: 20),

          Text(
            prayerName,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),

          const Spacer(),

          Text(
            formatDuration(remaining),
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
