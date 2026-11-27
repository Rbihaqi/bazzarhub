import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 56,
    this.backgroundColor = AppColors.primary,
    this.pressedColor = const Color(0xFF0D6136),
    this.borderRadius = 12,
  });

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final Color backgroundColor;
  final Color pressedColor;
  final double borderRadius;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null;

    final buttonColor = !isEnabled
        ? AppColors.border
        : _isPressed
        ? widget.pressedColor
        : widget.backgroundColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: _isPressed || !isEnabled
            ? []
            : [
                BoxShadow(
                  color: widget.backgroundColor.withAlpha(45),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onPressed,
          onHighlightChanged: (value) {
            if (!isEnabled || value == _isPressed) return;

            setState(() {
              _isPressed = value;
            });
          },
          borderRadius: BorderRadius.circular(widget.borderRadius),
          splashColor: Colors.white.withAlpha(45),
          child: SizedBox(
            width: double.infinity,
            height: widget.height,
            child: Center(
              child: Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
