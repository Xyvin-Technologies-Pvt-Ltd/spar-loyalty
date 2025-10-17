import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../config/theme/colors.dart';
import '../../../config/theme/text_styles.dart';

/// SPAR Secondary Button - Green outlined button
/// Usage: Secondary actions like "Buy Now", "Cancel", navigation
class SPARSecondaryButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final IconData? suffixIcon;
  final double? width;
  final double? height;

  const SPARSecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.suffixIcon,
    this.width,
    this.height,
  });

  @override
  State<SPARSecondaryButton> createState() => _SPARSecondaryButtonState();
}

class _SPARSecondaryButtonState extends State<SPARSecondaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
    HapticFeedback.lightImpact();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = widget.onPressed == null || widget.isLoading;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: isDisabled ? null : _onTapDown,
        onTapUp: isDisabled ? null : _onTapUp,
        onTapCancel: isDisabled ? null : _onTapCancel,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: widget.isFullWidth ? double.infinity : widget.width,
          height: widget.height ?? 56,
          decoration: BoxDecoration(
            color: _isPressed ? SPARColors.sparLightGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: OutlinedButton(
            onPressed: isDisabled ? null : widget.onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: SPARColors.sparGreen,
              disabledForegroundColor:
                  SPARColors.withDisabledOpacity(SPARColors.sparGreen),
              side: BorderSide(
                color: isDisabled
                    ? SPARColors.withDisabledOpacity(SPARColors.sparGreen)
                    : SPARColors.sparGreen,
                width: 2,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: widget.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        SPARColors.sparGreen,
                      ),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.icon != null) ...[
                        Icon(widget.icon, size: 20),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        widget.text,
                        style: SPARTextStyles.buttonText(
                          context,
                          color: SPARColors.sparGreen,
                        ),
                      ),
                      if (widget.suffixIcon != null) ...[
                        const SizedBox(width: 8),
                        Icon(widget.suffixIcon, size: 20),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

