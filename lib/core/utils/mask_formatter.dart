class MaskFormatter {
  MaskFormatter._();

  static double convertMoneyStringToDouble(String money) {
    if (money.trim().isEmpty) return 0.0;

    var cleanPrice = money
        .replaceAll('R\$', '')
        .replaceAll(RegExp(r'\s'), '')
        .trim();

    if (cleanPrice.contains(',') && cleanPrice.contains('.')) {
      cleanPrice = cleanPrice.replaceAll('.', '').replaceAll(',', '.');
    } else if (cleanPrice.contains(',')) {
      cleanPrice = cleanPrice.replaceAll(',', '.');
    } else if (cleanPrice.contains('.')) {
      final parts = cleanPrice.split('.');
      final isGroupedValue =
          parts.length > 2 || (parts.length == 2 && parts.last.length == 3);
      if (isGroupedValue) {
        cleanPrice = cleanPrice.replaceAll('.', '');
      }
    }

    return double.tryParse(cleanPrice) ?? 0.0;
  }

  static double convertToTwoDecimalsValue(double value) {
    return double.parse(value.toStringAsFixed(2));
  }

  static String convertMoneyDoubleToString(double money) {
    return money.toStringAsFixed(2);
  }

  static String convertToReais(String value) {
    var cleanValue = value
        .replaceAll('R\$', '')
        .replaceAll(RegExp(r'\s'), '')
        .replaceAll('+', '')
        .trim();

    final isNegative = cleanValue.contains('-');
    cleanValue = cleanValue.replaceAll('-', '');

    cleanValue = cleanValue.replaceAll(RegExp(r'[^\d.,]'), '');
    if (cleanValue.isEmpty) return 'R\$ 0,00';

    String integerPart;
    String decimalPart = '00';

    if (cleanValue.contains(',')) {
      final decimalSeparatorIndex = cleanValue.lastIndexOf(',');
      integerPart = cleanValue
          .substring(0, decimalSeparatorIndex)
          .replaceAll(RegExp(r'[.,]'), '');
      decimalPart = cleanValue
          .substring(decimalSeparatorIndex + 1)
          .replaceAll(RegExp(r'[^\d]'), '');
    } else if (cleanValue.contains('.')) {
      final parts = cleanValue.split('.');
      final isGroupedValue =
          parts.length > 2 || (parts.length == 2 && parts.last.length == 3);

      if (isGroupedValue) {
        integerPart = cleanValue.replaceAll('.', '');
      } else {
        integerPart = parts.first;
        decimalPart = parts.last;
      }
    } else {
      integerPart = cleanValue;
    }

    if (integerPart.isEmpty) integerPart = '0';
    integerPart = integerPart.replaceFirst(RegExp(r'^0+(?=\d)'), '');

    if (decimalPart.isEmpty) {
      decimalPart = '00';
    } else if (decimalPart.length == 1) {
      decimalPart = '${decimalPart}0';
    } else if (decimalPart.length > 2) {
      decimalPart = decimalPart.substring(0, 2);
    }

    final groupedInteger = _addThousandsSeparator(integerPart);
    final sign = isNegative ? '-' : '';

    return 'R\$ $sign$groupedInteger,$decimalPart';
  }

  static String _addThousandsSeparator(String value) {
    final integerDigits = value.isEmpty ? '0' : value;
    final buffer = StringBuffer();

    for (var i = 0; i < integerDigits.length; i++) {
      buffer.write(integerDigits[i]);
      if (i < integerDigits.length - 1 &&
          (integerDigits.length - i - 1) % 3 == 0) {
        buffer.write('.');
      }
    }

    return buffer.toString();
  }
}
