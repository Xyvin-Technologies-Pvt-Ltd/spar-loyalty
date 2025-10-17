import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../models/offer.dart';
import '../providers/cart_provider.dart';

class OffersModal extends StatelessWidget {
  final List<Offer> offers;
  final Offer? appliedOffer;
  final Function(Offer) onApplyOffer;
  final VoidCallback onRemoveOffer;

  const OffersModal({
    super.key,
    required this.offers,
    required this.appliedOffer,
    required this.onApplyOffer,
    required this.onRemoveOffer,
  });

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Separate available and unavailable offers
    final availableOffers =
        offers.where((offer) => offer.isAvailable(cart.subtotal)).toList();
    final unavailableOffers =
        offers.where((offer) => !offer.isAvailable(cart.subtotal)).toList();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Available Offers',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Order value: OMR ${cart.subtotal.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Offers List
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                // Available Offers Section
                if (availableOffers.isNotEmpty) ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.tertiary,
                              Theme.of(context)
                                  .colorScheme
                                  .tertiary
                                  .withOpacity(0.7),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'AVAILABLE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${availableOffers.length} ${availableOffers.length == 1 ? 'offer' : 'offers'}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 300.ms),
                  const SizedBox(height: 12),
                  ...availableOffers.asMap().entries.map((entry) {
                    final index = entry.key;
                    final offer = entry.value;
                    return _buildOfferCard(
                      context,
                      offer,
                      cart.subtotal,
                      isAvailable: true,
                      index: index,
                    );
                  }),
                  const SizedBox(height: 24),
                ],

                // Unavailable Offers Section
                if (unavailableOffers.isNotEmpty) ...[
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'UNAVAILABLE',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${unavailableOffers.length} ${unavailableOffers.length == 1 ? 'offer' : 'offers'}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ],
                  ).animate().fadeIn(duration: 300.ms, delay: 100.ms),
                  const SizedBox(height: 12),
                  ...unavailableOffers.asMap().entries.map((entry) {
                    final index = entry.key;
                    final offer = entry.value;
                    return _buildOfferCard(
                      context,
                      offer,
                      cart.subtotal,
                      isAvailable: false,
                      index: index + availableOffers.length,
                    );
                  }),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferCard(
    BuildContext context,
    Offer offer,
    double cartTotal, {
    required bool isAvailable,
    required int index,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isApplied = appliedOffer?.id == offer.id;
    final canApply = isAvailable && !isApplied;

    // Determine why offer is unavailable
    String? unavailableReason;
    if (!isAvailable) {
      if (!offer.isActive) {
        unavailableReason = 'Offer inactive';
      } else if (DateTime.now().isAfter(offer.expiryDate)) {
        unavailableReason = 'Expired';
      } else if (cartTotal < offer.minOrderValue) {
        final needed = offer.minOrderValue - cartTotal;
        unavailableReason = 'Add OMR ${needed.toStringAsFixed(2)} more';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isAvailable
            ? (isApplied
                ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                : (isDark ? const Color(0xFF2C2C2C) : Colors.white))
            : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isApplied
              ? Theme.of(context).colorScheme.primary
              : (isAvailable ? Colors.grey[300]! : Colors.grey[200]!),
          width: isApplied ? 2 : 1,
        ),
        boxShadow: [
          if (isAvailable)
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Stack(
        children: [
          // Discount badge
          if (isAvailable)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.secondary,
                      Theme.of(context).colorScheme.secondary.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                ),
                child: Text(
                  '${offer.discountPercent}% OFF',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.1)
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        offer.type == OfferType.bankOffer
                            ? Icons.account_balance
                            : offer.type == OfferType.firstOrder
                                ? Icons.celebration
                                : offer.type == OfferType.loyalty
                                    ? Icons.stars
                                    : Icons.local_offer,
                        color: isAvailable
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey[400],
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            offer.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: isAvailable ? null : Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            offer.description,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: isAvailable
                                          ? Colors.grey[700]
                                          : Colors.grey[500],
                                      height: 1.4,
                                    ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),

                          // Code and details
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: isAvailable
                                      ? Theme.of(context)
                                          .colorScheme
                                          .tertiary
                                          .withOpacity(0.1)
                                      : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: isAvailable
                                        ? Theme.of(context).colorScheme.tertiary
                                        : Colors.grey[400]!,
                                    style: BorderStyle.solid,
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  offer.code,
                                  style: TextStyle(
                                    color: isAvailable
                                        ? Theme.of(context).colorScheme.tertiary
                                        : Colors.grey[600],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              if (!isAvailable &&
                                  unavailableReason != null) ...[
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    unavailableReason,
                                    style: TextStyle(
                                      color: Colors.red[400],
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Min order value
                          Text(
                            'Min order: OMR ${offer.minOrderValue.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Action button
                if (isAvailable)
                  SizedBox(
                    width: double.infinity,
                    child: isApplied
                        ? OutlinedButton.icon(
                            onPressed: () {
                              onRemoveOffer();
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.check_circle, size: 18),
                            label: const Text('Applied'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                                  Theme.of(context).colorScheme.tertiary,
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.tertiary,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          )
                        : ElevatedButton(
                            onPressed: canApply
                                ? () {
                                    onApplyOffer(offer);
                                    Navigator.pop(context);
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('Apply Offer'),
                          ),
                  ),
              ],
            ),
          ),

          // Unavailable overlay
          if (!isAvailable)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms, delay: (50 * index).ms)
        .slideX(begin: 0.1, end: 0);
  }
}



