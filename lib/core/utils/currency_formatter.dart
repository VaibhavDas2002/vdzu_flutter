import 'package:intl/intl.dart';

/// Formats monetary amounts across currencies cleanly.
abstract final class CurrencyFormatter {
  static const Map<String, String> _symbols = {
    'INR': '₹',
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'JPY': '¥',
    'CAD': 'CA\$',
    'AUD': 'A\$',
  };

  static String symbolFor(String currencyCode) {
    return _symbols[currencyCode.toUpperCase()] ?? currencyCode.toUpperCase();
  }

  static String format(double amount, String currencyCode) {
    final code = currencyCode.toUpperCase();
    final locale = code == 'INR' ? 'en_IN' : 'en_US';
    final decimalDigits = code == 'JPY' ? 0 : (amount % 1 == 0 ? 0 : 2);
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbolFor(code),
      decimalDigits: decimalDigits,
    );
    return formatter.format(amount);
  }
}
