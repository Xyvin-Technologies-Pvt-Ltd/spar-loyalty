import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../../config/theme/text_styles.dart';

/// SPAR Points Badge - Gold badge for loyalty points
/// Usage: Loyalty screens, checkout, order success
class PointsBadge extends StatelessWidget {
  final int points;
  final bool showIcon;
  final double? fontSize;

  const PointsBadge({
    super.key,
    required this.points,
    this.showIcon = true,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: SPARColors.yellowGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: SPARColors.sparYellow.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            const Icon(
              Icons.star,
              size: 16,
              color: SPARColors.white,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            '+$points Points',
            style: SPARTextStyles.pointsText(context, color: SPARColors.white)
                .copyWith(fontSize: fontSize ?? 14),
          ),
        ],
      ),
    );
  }
}


