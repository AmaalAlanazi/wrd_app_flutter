// A function that converts a Duration value
// into a formatted string (HH:MM:SS).
// Used to display the countdown for the next prayer.

String formatDuration(Duration duration) {
  final hours = duration.inHours.toString().padLeft(2, '0');
  final minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
  final seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

  return "$hours:$minutes:$seconds";
}
