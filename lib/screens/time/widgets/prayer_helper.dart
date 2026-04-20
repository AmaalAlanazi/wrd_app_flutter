import 'package:muslim_data_flutter/muslim_data_flutter.dart';

// A helper class that contains functions related to prayer time logic.
// It compares the current time with prayer times
// and determines which prayer is the next one.
class PrayerHelper {
  static MapEntry<String, DateTime> getNextPrayer(PrayerTime prayer) {
    final now = DateTime.now();

    final prayers = {
      "الفجر": prayer.fajr,
      "الشروق": prayer.sunrise,
      "الظهر": prayer.dhuhr,
      "العصر": prayer.asr,
      "المغرب": prayer.maghrib,
      "العشاء": prayer.isha,
    };

    for (final p in prayers.entries) {
      if (p.value.isAfter(now)) {
        return p;
      }
    }

    return MapEntry("الفجر", prayer.fajr.add(const Duration(days: 1)));
  }
}
