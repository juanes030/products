import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String format(double value) {
    final formatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '', // quitamos el símbolo
      decimalDigits: 2,
    );
    return '\$ ${formatter.format(value)}';
  }
}
