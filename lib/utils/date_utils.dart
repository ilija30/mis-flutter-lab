String _twoDigits(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime date) =>
    '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

String formatTime(DateTime date) =>
    '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

String formatTimeLeft(DateTime examDate, {DateTime? now}) {
  final diff = examDate.difference(now ?? DateTime.now());
  if (diff.isNegative) {
    return 'Испитот е поминат';
  }
  return '${diff.inDays} дена, ${diff.inHours % 24} часа';
}
