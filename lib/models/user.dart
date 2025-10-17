class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String profileImageUrl;
  final int loyaltyPoints;
  final LoyaltyTier tier;
  final List<Address> addresses;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImageUrl,
    required this.loyaltyPoints,
    required this.tier,
    required this.addresses,
  });
}

class Address {
  final String id;
  final String label;
  final String fullAddress;
  final String city;
  final String postalCode;
  final bool isDefault;

  Address({
    required this.id,
    required this.label,
    required this.fullAddress,
    required this.city,
    required this.postalCode,
    this.isDefault = false,
  });
}

enum LoyaltyTier {
  silver,
  gold,
  platinum,
}
