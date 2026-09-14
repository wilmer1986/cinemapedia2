import 'package:intl/intl.dart';

class HumanFormats {
  static String number(double number) {
    double corrected = number * 1000;

    final formattedNumber = NumberFormat.compactCurrency(
      decimalDigits: 0,
      symbol: '',
      locale: 'en_US',
    ).format(corrected);
    return formattedNumber;
  }

  static String dobleDigito(double number) {
    final formatoDigito = NumberFormat.compactCurrency(
      symbol: '',
      decimalDigits: 1,
    ).format(number);
    return formatoDigito;
  }
  
  static String numbervote(double number,[int decimals = 0]) {
   // double corrected = number * 1000;

    final formattedNumber = NumberFormat.compactCurrency(
      decimalDigits: decimals,
      symbol: '',
      locale: 'en_US',
    ).format(number);
    return formattedNumber;
  }
  
}
