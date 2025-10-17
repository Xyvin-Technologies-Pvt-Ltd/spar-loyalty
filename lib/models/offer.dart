class Offer {
  final String id;
  final String title;
  final String description;
  final String code;
  final int discountPercent;
  final double? maxDiscount;
  final double minOrderValue;
  final DateTime expiryDate;
  final OfferType type;
  final bool isActive;

  Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.discountPercent,
    this.maxDiscount,
    required this.minOrderValue,
    required this.expiryDate,
    required this.type,
    this.isActive = true,
  });

  bool isAvailable(double cartTotal) {
    return isActive &&
        DateTime.now().isBefore(expiryDate) &&
        cartTotal >= minOrderValue;
  }
}

enum OfferType {
  general,
  bankOffer,
  firstOrder,
  loyalty,
}
