/// '1234567.5' → '1 234 567,5'
String formatForDisplay(String raw) {
  if (raw == 'Ошибка' || raw.contains('e')) return raw.replaceAll('.', ',');
  final negative = raw.startsWith('-');
  final body = negative ? raw.substring(1) : raw;
  final parts = body.split('.');
  final grouped = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '\u00A0',
  );
  return '${negative ? '-' : ''}$grouped${parts.length > 1 ? ',${parts[1]}' : ''}';
}
