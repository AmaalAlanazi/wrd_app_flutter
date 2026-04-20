import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslim_data_flutter/muslim_data_flutter.dart';
import 'package:wrd_app/core/cubits/theme_cubit.dart';
import 'package:wrd_app/core/themes/theme_app.dart';
import 'package:wrd_app/screens/time/widgets/prayer_row.dart';
import 'package:wrd_app/screens/time/widgets/time_formatter.dart';

// This screen displays all prayer times for the day.
// It also shows the next prayer and the remaining time for it.
// The countdown updates every second until the prayer time.

class PrayerTimesScreen extends StatelessWidget {
  final PrayerTime prayerTimes;
  final String nextPrayerName;
  final DateTime nextPrayerTime;

  const PrayerTimesScreen({
    super.key,
    required this.prayerTimes,
    required this.nextPrayerName,
    required this.nextPrayerTime,
  });

  @override
  Widget build(BuildContext context) {
    final gradient = Theme.of(context).brightness == Brightness.dark
        ? AppTheme.darkGradient
        : AppTheme.lightGradient;

    final textColor = Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;

    return Container(
      decoration: BoxDecoration(gradient: gradient),
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
          ],
        ),

        body: SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  Text(
                    "وقت الصلاة القادم بعد ",
                    style: TextStyle(color: textColor.withAlpha(179)),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "في الرياض",
                    style: TextStyle(fontSize: 18, color: textColor),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "الصلاة القادمة: $nextPrayerName",
                    style: TextStyle(fontSize: 18, color: textColor),
                  ),

                  StreamBuilder(
                    stream: Stream.periodic(const Duration(seconds: 1)),

                    builder: (context, snapshot) {
                      final remaining = nextPrayerTime.difference(
                        DateTime.now(),
                      );

                      return Text(
                        formatDuration(remaining),

                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  Expanded(
                    child: ListView(
                      children: [
                        prayerRow("الفجر", prayerTimes.fajr),
                        prayerRow("الشروق", prayerTimes.sunrise),
                        prayerRow("الظهر", prayerTimes.dhuhr),
                        prayerRow("العصر", prayerTimes.asr),
                        prayerRow("المغرب", prayerTimes.maghrib),
                        prayerRow("العشاء", prayerTimes.isha),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
