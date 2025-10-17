class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final String category;
  final bool inStock;
  final String unit;
  final double rating;
  final int reviewCount;
  final List<String> images;
  final String? nutritionalInfo;
  final int discount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.category,
    this.inStock = true,
    required this.unit,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.images,
    this.nutritionalInfo,
    this.discount = 0,
  });

  double get savings {
    if (originalPrice != null) {
      return originalPrice! - price;
    }
    return 0.0;
  }
}
