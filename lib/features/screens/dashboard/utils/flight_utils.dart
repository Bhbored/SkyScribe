String stopsLabel(int stops) {
  if (stops == 0) return 'Direct';
  if (stops == 1) return '1 stop';
  return '$stops stops';
}

String formatFlightDuration(DateTime departure, DateTime arrival) {
  final diff = arrival.difference(departure);
  final hours = diff.inHours;
  final minutes = diff.inMinutes % 60;
  if (minutes == 0) return '${hours}h';
  return '${hours}h ${minutes}m';
}
