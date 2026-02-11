class AmountFormatter {
  AmountFormatter._();

  static String format(dynamic value) {
    if (value == null) return "N/A";

    final num? amount = num.tryParse(value.toString());
    if (amount == null || amount <= 0) return "N/A";

    if (amount >= 10000000) {
      return "${(amount / 10000000).toStringAsFixed(1).replaceAll('.0', '')}Cr";
    } else if (amount >= 100000) {
      return "${(amount / 100000).toStringAsFixed(1).replaceAll('.0', '')}L";
    } else if (amount >= 1000) {
      return "${(amount / 1000).toStringAsFixed(1).replaceAll('.0', '')}K";
    } else {
      return amount.toString();
    }
  }
}
