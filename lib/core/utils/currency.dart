/// Philippine Peso (PHP) formatting for Food Ordering Hermana.
String formatPhp(double amount) {
  return '₱${amount.toStringAsFixed(2)}';
}
