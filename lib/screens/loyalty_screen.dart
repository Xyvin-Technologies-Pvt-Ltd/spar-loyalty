import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user.dart';
import '../services/dummy_data.dart';
import '../providers/language_provider.dart';
import '../config/strings.dart';

class LoyaltyScreen extends StatelessWidget {
  const LoyaltyScreen({super.key});

  String _getTierName(LoyaltyTier tier, String lang) {
    switch (tier) {
      case LoyaltyTier.silver:
        return AppStrings.get('silver', lang);
      case LoyaltyTier.gold:
        return AppStrings.get('gold', lang);
      case LoyaltyTier.platinum:
        return AppStrings.get('platinum', lang);
    }
  }

  Color _getTierColor(LoyaltyTier tier) {
    switch (tier) {
      case LoyaltyTier.silver:
        return Colors.grey;
      case LoyaltyTier.gold:
        return Colors.amber;
      case LoyaltyTier.platinum:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final User user = DummyData.getDummyUser();
    final languageProvider = context.watch<LanguageProvider>();
    final lang = languageProvider.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text('${AppStrings.get('loyalty_points', lang)} & Rewards'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Current Points Card
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _getTierColor(user.tier),
                    _getTierColor(user.tier).withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _getTierColor(user.tier).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.stars,
                    color: Colors.white,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${user.loyaltyPoints}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.get('loyalty_points', lang),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.workspace_premium,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${_getTierName(user.tier, lang)} ${AppStrings.get('tier', lang)}',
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

            // Progress to Next Tier
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progress to Platinum',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${user.loyaltyPoints} points'),
                              const Text('1000 points'),
                            ],
                          ),
                          const SizedBox(height: 8),
                          LinearProgressIndicator(
                            value: user.loyaltyPoints / 1000,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _getTierColor(LoyaltyTier.platinum),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${1000 - user.loyaltyPoints} points to go!',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Tier Benefits
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tier Benefits',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  _buildTierCard(
                    context,
                    LoyaltyTier.silver,
                    '0 - 499 points',
                    [
                      '1 point per OMR 1 spent',
                      '5% discount on select items',
                      'Birthday bonus points',
                    ],
                    lang,
                  ),
                  const SizedBox(height: 12),
                  _buildTierCard(
                    context,
                    LoyaltyTier.gold,
                    '500 - 999 points',
                    [
                      '1.5 points per OMR 1 spent',
                      '10% discount on select items',
                      'Birthday bonus points + gift',
                      'Priority customer support',
                    ],
                    lang,
                    isActive: user.tier == LoyaltyTier.gold,
                  ),
                  const SizedBox(height: 12),
                  _buildTierCard(
                    context,
                    LoyaltyTier.platinum,
                    '1000+ points',
                    [
                      '2 points per OMR 1 spent',
                      '15% discount on select items',
                      'Birthday bonus points + premium gift',
                      'Priority customer support',
                      'Free delivery on all orders',
                      'Exclusive early access to sales',
                    ],
                    lang,
                  ),
                ],
              ),
            ),

            // How to Earn Points
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How to Earn Points',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildEarnPointsItem(
                            Icons.shopping_cart,
                            'Shop',
                            'Earn 1 point for every OMR 1 spent',
                          ),
                          const Divider(),
                          _buildEarnPointsItem(
                            Icons.cake,
                            'Birthday Bonus',
                            'Get 100 bonus points on your birthday',
                          ),
                          const Divider(),
                          _buildEarnPointsItem(
                            Icons.share,
                            'Refer a Friend',
                            'Earn 50 points for each successful referral',
                          ),
                          const Divider(),
                          _buildEarnPointsItem(
                            Icons.rate_review,
                            'Write Reviews',
                            'Get 10 points for each product review',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Redeem Points
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Redeem Points',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildRedeemItem(
                            context,
                            '100 Points',
                            'OMR 1 Discount',
                            user.loyaltyPoints >= 100,
                          ),
                          const Divider(),
                          _buildRedeemItem(
                            context,
                            '500 Points',
                            'OMR 5 Discount',
                            user.loyaltyPoints >= 500,
                          ),
                          const Divider(),
                          _buildRedeemItem(
                            context,
                            '1000 Points',
                            'OMR 10 Discount + Free Delivery',
                            user.loyaltyPoints >= 1000,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTierCard(
    BuildContext context,
    LoyaltyTier tier,
    String pointsRange,
    List<String> benefits,
    String lang, {
    bool isActive = false,
  }) {
    return Card(
      color: isActive ? _getTierColor(tier).withOpacity(0.1) : null,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.workspace_premium,
                  color: _getTierColor(tier),
                  size: 32,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _getTierName(tier, lang),
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: _getTierColor(tier),
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        if (isActive) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _getTierColor(tier),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Current',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      pointsRange,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...benefits.map((benefit) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: _getTierColor(tier),
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(benefit),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildEarnPointsItem(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.green),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRedeemItem(
    BuildContext context,
    String points,
    String reward,
    bool canRedeem,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  points,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  reward,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: canRedeem
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Redeemed: $reward')),
                    );
                  }
                : null,
            child: const Text('Redeem'),
          ),
        ],
      ),
    );
  }
}
