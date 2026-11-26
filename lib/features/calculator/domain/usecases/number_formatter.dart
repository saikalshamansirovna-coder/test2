/// Превращает double в строку для хранения в состоянии.
String formatNumber(double v) {
  if (v.isNaN || v.isInfinite) throw ArgumentError('Invalid number');
  if (v == v.roundToDouble() && v.abs() < 1e9) return v.toInt().toString();
  var s = v.toStringAsPrecision(9);
  if (s.contains('e')) return s;
  if (s.contains('.')) {
    s = s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  }
  return s;
}
