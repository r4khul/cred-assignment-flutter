import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/models/bill_model.dart';

class FlipperTextWidget extends StatefulWidget {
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
  State<FlipperTextWidget> createState() => _FlipperTextWidgetState();
}

class _FlipperTextWidgetState extends State<FlipperTextWidget> {
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    if (widget.config.texts.length <= 1) return;

    _timer?.cancel();
    _timer = Timer.periodic(widget.config.displayDuration, (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % widget.config.texts.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.config.texts.isEmpty) {
      return Text(
        widget.fallbackText.toLowerCase(),
        style: widget.textStyle,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Text(
      widget.config.texts[_currentIndex].toLowerCase(),
      style: widget.textStyle,
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
