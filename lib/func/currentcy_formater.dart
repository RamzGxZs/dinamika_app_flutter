import 'package:currency_formatter/currency_formatter.dart';

final CurrencyFormat idrSettings = CurrencyFormat(
  symbol: 'Rp',
  symbolSide: SymbolSide.left, 
  thousandSeparator: '.', 
  decimalSeparator: ',', 
  symbolSeparator: '. ', 
);

String currentcy(double number) {
  return CurrencyFormatter.format(number, idrSettings);
}
