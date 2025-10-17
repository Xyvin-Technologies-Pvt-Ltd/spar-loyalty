import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../config/theme/colors.dart';
import '../../../config/theme/text_styles.dart';

/// SPAR Quantity Stepper - Modern stepper for quantity selection
/// Usage: Product detail, cart items
class QuantityStepper extends StatelessWidget {
  final int quantity;
  final int minQuantity;
  final int maxQuantity;
  final ValueChanged<int> onChanged;
  final bool enabled;

  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onChanged,
    this.minQuantity = 1,
    this.maxQuantity = 99,
    this.enabled = true,
  });

  void _increment() {
    if (quantity < maxQuantity && enabled) {
      HapticFeedback.lightImpact();
      onChanged(quantity + 1);
    }
  }

  void _decrement() {
    if (quantity > minQuantity && enabled) {
      HapticFeedback.lightImpact();
      onChanged(quantity - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool canDecrement = enabled && quantity > minQuantity;
    final bool canIncrement = enabled && quantity < maxQuantity;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: enabled ? SPARColors.backgroundGrey : SPARColors.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Decrement button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: canDecrement ? _decrement : null,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(8),
              ),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: canDecrement
                      ? SPARColors.sparLightGreen
                      : Colors.transparent,
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(8),
                  ),
                ),
                child: Icon(
                  Icons.remove,
                  size: 18,
                  color: canDecrement
                      ? SPARColors.sparGreen
                      : SPARColors.withDisabledOpacity(SPARColors.mediumGrey),
                ),
              ),
            ),
          ),

          // Quantity display
          Container(
            width: 50,
            alignment: Alignment.center,
            child: Text(
              quantity.toString(),
              style: SPARTextStyles.titleMedium(
                context,
                color: enabled ? SPARColors.darkGrey : SPARColors.mediumGrey,
              ).copyWith(fontWeight: FontWeight.bold),
            ),
          ),

          // Increment button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: canIncrement ? _increment : null,
              borderRadius: const BorderRadius.horizontal(
                right: Radius.circular(8),
              ),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: canIncrement
                      ? SPARColors.sparLightGreen
                      : Colors.transparent,
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(8),
                  ),
                ),
                child: Icon(
                  Icons.add,
                  size: 18,
                  color: canIncrement
                      ? SPARColors.sparGreen
                      : SPARColors.withDisabledOpacity(SPARColors.mediumGrey),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


