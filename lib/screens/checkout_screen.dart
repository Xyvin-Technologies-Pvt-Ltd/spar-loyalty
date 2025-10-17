import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/language_provider.dart';
import '../services/dummy_data.dart';
import '../models/user.dart';
import '../models/offer.dart';
import '../config/strings.dart';
import '../widgets/offers_modal.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final User _user = DummyData.getDummyUser();
  final List<Offer> _offers = DummyData.getOffers();
  Address? _selectedAddress;
  String _selectedPayment = 'cash_on_delivery';
  Offer? _appliedOffer;

  @override
  void initState() {
    super.initState();
    _selectedAddress = _user.addresses.firstWhere((addr) => addr.isDefault);
  }

  void _applyOffer(Offer offer, CartProvider cart) {
    if (cart.subtotal >= offer.minOrderValue) {
      double discountAmount = cart.subtotal * (offer.discountPercent / 100);
      if (offer.maxDiscount != null && discountAmount > offer.maxDiscount!) {
        discountAmount = offer.maxDiscount!;
      }
      cart.applyDiscount(discountAmount);
      setState(() {
        _appliedOffer = offer;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Offer applied successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Minimum order value is OMR ${offer.minOrderValue.toStringAsFixed(2)}',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _placeOrder(BuildContext context) {
    final cart = context.read<CartProvider>();
    final pointsEarned = cart.total.floor();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Order Placed Successfully!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              'Your order has been placed successfully',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Icon(Icons.stars, color: Colors.amber, size: 32),
                  const SizedBox(height: 8),
                  Text(
                    "You've earned $pointsEarned SPAR Points!",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              cart.clearCart();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('Continue Shopping'),
          ),
          ElevatedButton(
            onPressed: () {
              cart.clearCart();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: const Text('View Orders'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final lang = languageProvider.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          final pointsToEarn = cart.total.floor();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Delivery Address
                      Text(
                        AppStrings.get('select_address', lang),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      ..._user.addresses.map((address) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: RadioListTile<Address>(
                            value: address,
                            groupValue: _selectedAddress,
                            onChanged: (value) {
                              setState(() {
                                _selectedAddress = value;
                              });
                            },
                            title: Row(
                              children: [
                                Text(address.label),
                                if (address.isDefault) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      'Default',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(address.fullAddress),
                                Text('${address.city} - ${address.postalCode}'),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                      const SizedBox(height: 24),

                      // Payment Method
                      Text(
                        AppStrings.get('select_payment', lang),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      Card(
                        child: RadioListTile<String>(
                          value: 'cash_on_delivery',
                          groupValue: _selectedPayment,
                          onChanged: (value) {
                            setState(() {
                              _selectedPayment = value!;
                            });
                          },
                          title: Text(AppStrings.get('cash_on_delivery', lang)),
                          secondary: const Icon(Icons.money),
                        ),
                      ),
                      Card(
                        child: RadioListTile<String>(
                          value: 'credit_card',
                          groupValue: _selectedPayment,
                          onChanged: (value) {
                            setState(() {
                              _selectedPayment = value!;
                            });
                          },
                          title: Text(AppStrings.get('credit_card', lang)),
                          secondary: const Icon(Icons.credit_card),
                        ),
                      ),
                      Card(
                        child: RadioListTile<String>(
                          value: 'wallet',
                          groupValue: _selectedPayment,
                          onChanged: (value) {
                            setState(() {
                              _selectedPayment = value!;
                            });
                          },
                          title: Text(AppStrings.get('wallet', lang)),
                          secondary: const Icon(Icons.account_balance_wallet),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Offers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppStrings.get('offers', lang),
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Row(
                            children: [
                              if (_appliedOffer != null)
                                TextButton(
                                  onPressed: () {
                                    cart.applyDiscount(0);
                                    setState(() {
                                      _appliedOffer = null;
                                    });
                                  },
                                  child: const Text('Remove'),
                                ),
                              TextButton.icon(
                                onPressed: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) =>
                                        DraggableScrollableSheet(
                                      initialChildSize: 0.75,
                                      minChildSize: 0.5,
                                      maxChildSize: 0.95,
                                      builder: (context, scrollController) =>
                                          OffersModal(
                                        offers: _offers,
                                        appliedOffer: _appliedOffer,
                                        onApplyOffer: (offer) =>
                                            _applyOffer(offer, cart),
                                        onRemoveOffer: () {
                                          cart.applyDiscount(0);
                                          setState(() {
                                            _appliedOffer = null;
                                          });
                                        },
                                      ),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.arrow_forward_ios,
                                    size: 14),
                                label: const Text('More Offers'),
                                style: TextButton.styleFrom(
                                  foregroundColor:
                                      Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Show only available offers (limit to 2)
                      ..._offers
                          .where((offer) => offer.isAvailable(cart.subtotal))
                          .take(2)
                          .map((offer) {
                        final isApplied = _appliedOffer?.id == offer.id;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: isApplied
                                ? Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.1)
                                : null,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isApplied
                                  ? Theme.of(context).colorScheme.primary
                                  : Colors.grey[300]!,
                              width: isApplied ? 2 : 1,
                            ),
                          ),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                offer.type == OfferType.bankOffer
                                    ? Icons.account_balance
                                    : offer.type == OfferType.firstOrder
                                        ? Icons.celebration
                                        : offer.type == OfferType.loyalty
                                            ? Icons.stars
                                            : Icons.local_offer,
                                color: Theme.of(context).colorScheme.primary,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              offer.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(
                                  offer.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey[700]),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    offer.code,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .tertiary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            trailing: isApplied
                                ? Icon(Icons.check_circle,
                                    color:
                                        Theme.of(context).colorScheme.tertiary,
                                    size: 28)
                                : TextButton(
                                    onPressed: () => _applyOffer(offer, cart),
                                    style: TextButton.styleFrom(
                                      backgroundColor: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(0.1),
                                      foregroundColor:
                                          Theme.of(context).colorScheme.primary,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text('Apply'),
                                  ),
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 300.ms)
                            .slideY(begin: 0.1, end: 0);
                      }).toList(),
                      const SizedBox(height: 24),

                      // Loyalty Points Earning
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withOpacity(0.7),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.stars,
                                color: Colors.white, size: 32),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppStrings.get('you_will_earn', lang),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '$pointsToEarn ${AppStrings.get('points_on_this_order', lang)}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Price Summary
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.get('total', lang),
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        Text(
                          'OMR ${cart.total.toStringAsFixed(2)}',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _placeOrder(context),
                        child: Text(AppStrings.get('place_order', lang)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
