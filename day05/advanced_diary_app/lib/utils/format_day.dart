const List<String> _monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String formatDay(DateTime date) {
  return '${_monthNames[date.month - 1]} ${date.day}, ${date.year}';
}
