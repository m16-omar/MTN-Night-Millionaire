class Formatters {
  Formatters._();

  static String formatCurrency(double amount, {String symbol = '₦'}) {
    return '$symbol${amount.toStringAsFixed(2)}';
  }
}
