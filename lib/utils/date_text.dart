const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "4 Dec 2026"
String formatReleaseDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

/// "Today", "Yesterday" or "10 Dec 2026".
String formatDay(DateTime date) {
  final now = DateTime.now();
  bool sameDay(DateTime d) => d.year == date.year && d.month == date.month && d.day == date.day;
  if (sameDay(now)) return 'Today';
  if (sameDay(DateTime(now.year, now.month, now.day - 1))) return 'Yesterday';
  return formatReleaseDate(date);
}
