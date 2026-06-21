String formatTaskDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

DateTime? parseTaskDate(String text) {
  if (text.isEmpty || text == 'Sem data') return null;

  final parts = text.split('/');
  if (parts.length != 3) return null;

  final day = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);

  if (day == null || month == null || year == null) return null;

  try {
    return DateTime(year, month, day);
  } catch (_) {
    return null;
  }
}

String displayTaskDate(DateTime? date) {
  if (date == null) return 'Sem data';
  return formatTaskDate(date);
}
