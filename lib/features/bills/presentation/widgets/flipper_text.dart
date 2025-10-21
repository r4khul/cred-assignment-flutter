import 'package:flutter/material.dart';
import '../../data/models/bill_model.dart';

class FlipperTextWidget extends StatelessWidget {
  final FlipperConfig config;
  final String fallbackText;
  final TextStyle? textStyle;

  const FlipperTextWidget({
    super.key,
    required this.config,
    required this.fallbackText,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    if (config.texts.isEmpty) {
      return Text(
        fallbackText.toLowerCase(),
        style: textStyle,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      config.texts.first.toLowerCase(),
      style: textStyle,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
