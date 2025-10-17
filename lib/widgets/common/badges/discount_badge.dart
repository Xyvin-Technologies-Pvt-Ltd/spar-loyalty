import 'package:flutter/material.dart';
import '../../../config/theme/colors.dart';
import '../../../config/theme/text_styles.dart';

/// SPAR Discount Badge - Red badge for displaying discounts
/// Usage: Product cards, offer cards
class DiscountBadge extends StatelessWidget {
  final int discountPercentage;
  final double? size;

  const DiscountBadge({
    super.key,
    required this.discountPercentage,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final double badgeSize = size ?? 12;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: badgeSize * 0.67,
        vertical: badgeSize * 0.5,
      ),
      decoration: BoxDecoration(
        color: SPARColors.sparRed,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: SPARColors.sparRed.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        '$discountPercentage% OFF',
        style: SPARTextStyles.discountBadgeText(context).copyWith(
          fontSize: badgeSize,
        ),
      ),
    );
  }
}

