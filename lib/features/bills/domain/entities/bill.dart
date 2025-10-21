class Bill {
  final String name;
  final String account;
  final String amount;
  final String status;
  final String? logoUrl;
  final String? logoBgColor;
  final String? logoShape;
  final FlipperConfig? flipperConfig;
  final String? paymentTag;

  const Bill({
    required this.name,
    required this.account,
    required this.amount,
    required this.status,
    this.logoUrl,
    this.logoBgColor,
    this.logoShape,
    this.flipperConfig,
    this.paymentTag,
  });
}

class FlipperConfig {
  final List<String> texts;
  final Duration displayDuration;
  final int flipCount;

  const FlipperConfig({
    required this.texts,
    required this.displayDuration,
    required this.flipCount,
  });
}

