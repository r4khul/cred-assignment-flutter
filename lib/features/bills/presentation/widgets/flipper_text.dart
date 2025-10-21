import 'dart:async';
import 'package:flutter/material.dart';
import '../../domain/entities/bill.dart';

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

class _FlipperTextWidgetState extends State<FlipperTextWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeOut;
  late Animation<double> _fadeIn;
  late Animation<double> _slideOut;
  late Animation<double> _slideIn;

  int _currentIndex = 0;
  int? _targetIndex;
  Timer? _displayTimer;
  Timer? _transitionTimer;
  int _completedFlips = 0;

  bool _isFadingOut = false;
  bool _isFadingIn = false;
  bool _isShowingText = true;
  bool _isResetting = false;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startDisplayTimer();
  }

  void _setupAnimations() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _fadeOut = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _fadeIn = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _slideOut = Tween<double>(
      begin: 0.0,
      end: -30.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _slideIn = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    ));

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && _isFadingOut) {
        _startFadeIn();
      } else if (status == AnimationStatus.completed && _isFadingIn) {
        _completeTransition();
      }
    });
  }

  void _startDisplayTimer() {
    if (widget.config.texts.length <= 1) return;

    final flipCount = widget.config.flipCount;
    if (flipCount > 0 && _completedFlips >= flipCount) {
      _displayTimer?.cancel();
      _displayTimer = Timer(widget.config.displayDuration, () {
        if (!mounted) return;
        _isResetting = true;
        _startFadeOut();
      });
      return;
    }

    _displayTimer?.cancel();
    _displayTimer = Timer(widget.config.displayDuration, () {
      if (!mounted) return;
      _startFadeOut();
    });
  }

  void _startFadeOut() {
    setState(() {
      _isFadingOut = true;
      _isShowingText = false;
    });

    _controller.duration = const Duration(milliseconds: 400);
    _controller.forward(from: 0.0);
  }

  void _startFadeIn() {
    setState(() {
      _isFadingOut = false;
    });

    _transitionTimer?.cancel();
    _transitionTimer = Timer(const Duration(milliseconds: 150), () {
      if (!mounted) return;

      if (_isResetting) {
        _targetIndex = 0;
        _isResetting = false;
      } else {
        _targetIndex = (_currentIndex + 1) % widget.config.texts.length;
      }

      setState(() {
        _isFadingIn = true;
      });

      _controller.duration = const Duration(milliseconds: 400);
      _controller.forward(from: 0.0);
    });
  }

  void _completeTransition() {
    final newIndex = _targetIndex!;

    if (newIndex == widget.config.texts.length - 1 &&
        _currentIndex < newIndex) {
      _completedFlips++;
    }

    if (newIndex == 0 && _currentIndex == widget.config.texts.length - 1) {
      _completedFlips = 0;
    }

    setState(() {
      _isFadingIn = false;
      _isShowingText = true;
      _currentIndex = newIndex;
      _targetIndex = null;
    });

    _controller.reset();
    _startDisplayTimer();
  }

  @override
  void dispose() {
    _displayTimer?.cancel();
    _transitionTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Color _getTextColor(String text) {
    return text.toLowerCase().contains('due') ? Colors.red : Colors.green;
  }

  TextStyle _getTextStyle(String text) {
    return TextStyle(
      fontSize: 10,
      color: _getTextColor(text),
      fontWeight: FontWeight.bold,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.config.texts.isEmpty) {
      return Text(
        widget.fallbackText,
        style: widget.textStyle,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }

    final currentText = widget.config.texts[_currentIndex];

    return SizedBox(
      height: 16,
      child: RepaintBoundary(
        child: ClipRect(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Stack(
                alignment: Alignment.center,
                children: [
                if (_isShowingText || _isFadingOut)
                  Transform.translate(
                    offset: Offset(0, _isFadingOut ? _slideOut.value : 0.0),
                    child: Opacity(
                      opacity: _isFadingOut ? _fadeOut.value : 1.0,
                      child: Text(
                        currentText,
                        style: _getTextStyle(currentText),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                if (_isFadingIn && _targetIndex != null)
                  Transform.translate(
                    offset: Offset(0, _slideIn.value),
                    child: Opacity(
                      opacity: _fadeIn.value,
                      child: Text(
                        widget.config.texts[_targetIndex!],
                        style: _getTextStyle(widget.config.texts[_targetIndex!]),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
