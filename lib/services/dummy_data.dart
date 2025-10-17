import '../models/product.dart';
import '../models/category.dart';
import '../models/banner_item.dart';
import '../models/offer.dart';
import '../models/order.dart';
import '../models/user.dart';

class DummyData {
  static List<Category> getCategories() {
    return [
      Category(
        id: '1',
        name: 'Fresh Food',
        icon: '🥬',
        imageUrl:
            'https://images.unsplash.com/photo-1540420773420-3366772f4999',
      ),
      Category(
        id: '2',
        name: 'Groceries',
        icon: '🛒',
        imageUrl:
            'https://images.unsplash.com/photo-1588964895597-cfccd6e2dbf9',
      ),
      Category(
        id: '3',
        name: 'Beverages',
        icon: '🥤',
        imageUrl:
            'https://images.unsplash.com/photo-1523677011781-c91d1aca0d9f',
      ),
      Category(
        id: '4',
        name: 'Household',
        icon: '🏠',
        imageUrl:
            'https://images.unsplash.com/photo-1585421514738-01798e348b17',
      ),
      Category(
        id: '5',
        name: 'Dairy',
        icon: '🥛',
        imageUrl: 'https://images.unsplash.com/photo-1563636619-e9143da7973b',
      ),
      Category(
        id: '6',
        name: 'Snacks',
        icon: '🍿',
        imageUrl:
            'https://images.unsplash.com/photo-1621939514649-280e2ee25f60',
      ),
      Category(
        id: '7',
        name: 'Bakery',
        icon: '🍞',
        imageUrl:
            'https://images.unsplash.com/photo-1509440159596-0249088772ff',
      ),
      Category(
        id: '8',
        name: 'Personal Care',
        icon: '🧴',
        imageUrl: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883',
      ),
    ];
  }

  static List<Product> getProducts() {
    return [
      // Fresh Food
      Product(
        id: '1',
        name: 'Fresh Tomatoes',
        description: 'Farm fresh red tomatoes, perfectly ripe and juicy',
        price: 2.50,
        originalPrice: 3.00,
        imageUrl:
            'https://images.unsplash.com/photo-1592924357228-91a4daadcfea',
        category: '1',
        unit: '1 kg',
        rating: 4.5,
        reviewCount: 120,
        images: [
          'https://images.unsplash.com/photo-1592924357228-91a4daadcfea',
          'https://images.unsplash.com/photo-1546470427-e26264be0b0d',
        ],
        nutritionalInfo: 'Energy: 18 kcal, Carbs: 3.9g, Protein: 0.9g',
        discount: 17,
      ),
      Product(
        id: '2',
        name: 'Organic Spinach',
        description: 'Fresh organic spinach leaves, rich in iron and vitamins',
        price: 3.00,
        imageUrl:
            'https://images.unsplash.com/photo-1576045057995-568f588f82fb',
        category: '1',
        unit: '500g',
        rating: 4.7,
        reviewCount: 85,
        images: [
          'https://images.unsplash.com/photo-1576045057995-568f588f82fb',
        ],
        nutritionalInfo: 'Energy: 23 kcal, Iron: 2.7mg, Vitamin A: 469µg',
        discount: 0,
      ),
      Product(
        id: '3',
        name: 'Fresh Carrots',
        description:
            'Crunchy and sweet carrots, perfect for salads and cooking',
        price: 1.80,
        originalPrice: 2.20,
        imageUrl:
            'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37',
        category: '1',
        unit: '1 kg',
        rating: 4.6,
        reviewCount: 95,
        images: [
          'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37',
        ],
        discount: 18,
      ),

      // Groceries
      Product(
        id: '4',
        name: 'Basmati Rice',
        description: 'Premium quality long grain basmati rice',
        price: 12.50,
        originalPrice: 15.00,
        imageUrl:
            'https://images.unsplash.com/photo-1586201375761-83865001e31c',
        category: '2',
        unit: '5 kg',
        rating: 4.8,
        reviewCount: 250,
        images: [
          'https://images.unsplash.com/photo-1586201375761-83865001e31c',
        ],
        nutritionalInfo: 'Energy: 365 kcal per 100g, Carbs: 80g',
        discount: 17,
      ),
      Product(
        id: '5',
        name: 'Whole Wheat Flour',
        description: 'Stone ground whole wheat flour, rich in fiber',
        price: 4.50,
        imageUrl:
            'https://images.unsplash.com/photo-1628588678768-8b9bc3a05e8e',
        category: '2',
        unit: '2 kg',
        rating: 4.5,
        reviewCount: 180,
        images: [
          'https://images.unsplash.com/photo-1628588678768-8b9bc3a05e8e',
        ],
        discount: 0,
      ),
      Product(
        id: '6',
        name: 'Olive Oil',
        description: 'Extra virgin olive oil, cold pressed',
        price: 18.00,
        originalPrice: 22.00,
        imageUrl:
            'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5',
        category: '2',
        unit: '1 L',
        rating: 4.9,
        reviewCount: 310,
        images: [
          'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5',
        ],
        discount: 18,
      ),

      // Beverages
      Product(
        id: '7',
        name: 'Orange Juice',
        description: '100% pure orange juice, no added sugar',
        price: 3.50,
        imageUrl:
            'https://images.unsplash.com/photo-1600271886742-f049cd451bba',
        category: '3',
        unit: '1 L',
        rating: 4.4,
        reviewCount: 140,
        images: [
          'https://images.unsplash.com/photo-1600271886742-f049cd451bba',
        ],
        discount: 0,
      ),
      Product(
        id: '8',
        name: 'Green Tea',
        description: 'Premium green tea bags, rich in antioxidants',
        price: 5.00,
        originalPrice: 6.50,
        imageUrl:
            'https://images.unsplash.com/photo-1564890369478-c89ca6d9cde9',
        category: '3',
        unit: '25 bags',
        rating: 4.6,
        reviewCount: 200,
        images: [
          'https://images.unsplash.com/photo-1564890369478-c89ca6d9cde9',
        ],
        discount: 23,
      ),
      Product(
        id: '9',
        name: 'Mineral Water',
        description: 'Natural mineral water, pack of 6 bottles',
        price: 2.50,
        imageUrl: 'https://images.unsplash.com/photo-1548839140-29a749e1cf4d',
        category: '3',
        unit: '6 x 1.5L',
        rating: 4.3,
        reviewCount: 90,
        images: [
          'https://images.unsplash.com/photo-1548839140-29a749e1cf4d',
        ],
        discount: 0,
      ),

      // Dairy
      Product(
        id: '10',
        name: 'Fresh Milk',
        description: 'Full cream fresh milk, pasteurized',
        price: 2.80,
        imageUrl: 'https://images.unsplash.com/photo-1550583724-b2692b85b150',
        category: '5',
        unit: '2 L',
        rating: 4.7,
        reviewCount: 280,
        images: [
          'https://images.unsplash.com/photo-1550583724-b2692b85b150',
        ],
        discount: 0,
      ),
      Product(
        id: '11',
        name: 'Greek Yogurt',
        description: 'Thick and creamy Greek style yogurt',
        price: 4.50,
        originalPrice: 5.50,
        imageUrl:
            'https://images.unsplash.com/photo-1488477181946-6428a0291777',
        category: '5',
        unit: '500g',
        rating: 4.8,
        reviewCount: 190,
        images: [
          'https://images.unsplash.com/photo-1488477181946-6428a0291777',
        ],
        discount: 18,
      ),
      Product(
        id: '12',
        name: 'Cheddar Cheese',
        description: 'Aged cheddar cheese, perfect for sandwiches',
        price: 6.00,
        imageUrl:
            'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d',
        category: '5',
        unit: '400g',
        rating: 4.6,
        reviewCount: 165,
        images: [
          'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d',
        ],
        discount: 0,
      ),

      // Snacks
      Product(
        id: '13',
        name: 'Mixed Nuts',
        description: 'Premium roasted mixed nuts with sea salt',
        price: 8.00,
        originalPrice: 10.00,
        imageUrl:
            'https://images.unsplash.com/photo-1599599810769-bcde5a160d32',
        category: '6',
        unit: '250g',
        rating: 4.7,
        reviewCount: 220,
        images: [
          'https://images.unsplash.com/photo-1599599810769-bcde5a160d32',
        ],
        discount: 20,
      ),
      Product(
        id: '14',
        name: 'Potato Chips',
        description: 'Crispy potato chips with sea salt',
        price: 2.50,
        imageUrl:
            'https://images.unsplash.com/photo-1566478989037-eec170784d0b',
        category: '6',
        unit: '150g',
        rating: 4.4,
        reviewCount: 145,
        images: [
          'https://images.unsplash.com/photo-1566478989037-eec170784d0b',
        ],
        discount: 0,
      ),

      // Bakery
      Product(
        id: '15',
        name: 'Whole Wheat Bread',
        description: 'Freshly baked whole wheat bread',
        price: 1.80,
        imageUrl:
            'https://images.unsplash.com/photo-1509440159596-0249088772ff',
        category: '7',
        unit: '450g',
        rating: 4.5,
        reviewCount: 170,
        images: [
          'https://images.unsplash.com/photo-1509440159596-0249088772ff',
        ],
        discount: 0,
      ),
      Product(
        id: '16',
        name: 'Chocolate Croissant',
        description: 'Buttery croissant with chocolate filling',
        price: 2.20,
        originalPrice: 2.80,
        imageUrl: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a',
        category: '7',
        unit: '2 pcs',
        rating: 4.9,
        reviewCount: 310,
        images: [
          'https://images.unsplash.com/photo-1555507036-ab1f4038808a',
        ],
        discount: 21,
      ),
    ];
  }

  static List<BannerItem> getBanners() {
    return [
      BannerItem(
        id: '1',
        imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e',
        title: '50% OFF on Fresh Vegetables',
        subtitle: 'Limited time offer',
        categoryId: '1',
      ),
      BannerItem(
        id: '2',
        imageUrl:
            'https://images.unsplash.com/photo-1606787366850-de6ba04b0fb2',
        title: 'Buy 1 Get 1 Free on Snacks',
        subtitle: 'This weekend only',
        categoryId: '6',
      ),
      BannerItem(
        id: '3',
        imageUrl:
            'https://images.unsplash.com/photo-1534939561126-855b8675edd7',
        title: 'New Arrivals in Dairy',
        subtitle: 'Check out now',
        categoryId: '5',
      ),
    ];
  }

  static List<Offer> getOffers() {
    return [
      Offer(
        id: '1',
        title: '10% Off with Bank Muscat',
        description:
            'Get 10% instant discount on orders above OMR 50 with Bank Muscat Credit Card',
        code: 'BANKMUSCAT10',
        discountPercent: 10,
        maxDiscount: 15.0,
        minOrderValue: 50.0,
        expiryDate: DateTime.now().add(const Duration(days: 30)),
        type: OfferType.bankOffer,
        isActive: true,
      ),
      Offer(
        id: '2',
        title: 'First Order Discount',
        description: 'Flat 20% off on your first order, no minimum order value',
        code: 'FIRST20',
        discountPercent: 20,
        maxDiscount: 20.0,
        minOrderValue: 0.0,
        expiryDate: DateTime.now().add(const Duration(days: 60)),
        type: OfferType.firstOrder,
        isActive: true,
      ),
      Offer(
        id: '3',
        title: 'Weekend Special',
        description: 'Get 15% off on orders above OMR 100 this weekend',
        code: 'WEEKEND15',
        discountPercent: 15,
        maxDiscount: 25.0,
        minOrderValue: 100.0,
        expiryDate: DateTime.now().add(const Duration(days: 7)),
        type: OfferType.general,
        isActive: true,
      ),
      Offer(
        id: '4',
        title: 'Loyalty Reward',
        description: 'Use your SPAR points to get 500 points = OMR 5 discount',
        code: 'LOYALTY500',
        discountPercent: 0,
        minOrderValue: 30.0,
        expiryDate: DateTime.now().add(const Duration(days: 90)),
        type: OfferType.loyalty,
        isActive: true,
      ),
      // More offers - some inactive
      Offer(
        id: '5',
        title: 'Super Saver 25%',
        description: 'Get 25% off on orders above OMR 150',
        code: 'SUPER25',
        discountPercent: 25,
        maxDiscount: 40.0,
        minOrderValue: 150.0,
        expiryDate: DateTime.now().add(const Duration(days: 15)),
        type: OfferType.general,
        isActive: true,
      ),
      Offer(
        id: '6',
        title: 'Bank Dhofar Exclusive',
        description: '12% instant discount with Bank Dhofar cards',
        code: 'DHOFAR12',
        discountPercent: 12,
        maxDiscount: 18.0,
        minOrderValue: 40.0,
        expiryDate: DateTime.now().add(const Duration(days: 20)),
        type: OfferType.bankOffer,
        isActive: true,
      ),
      Offer(
        id: '7',
        title: 'Mega Deal - Expired',
        description: 'Get 30% off on orders above OMR 200',
        code: 'MEGA30',
        discountPercent: 30,
        maxDiscount: 60.0,
        minOrderValue: 200.0,
        expiryDate: DateTime.now().subtract(const Duration(days: 5)),
        type: OfferType.general,
        isActive: false,
      ),
      Offer(
        id: '8',
        title: 'Special Promo - Inactive',
        description: 'Flat 18% off on all orders',
        code: 'PROMO18',
        discountPercent: 18,
        maxDiscount: 35.0,
        minOrderValue: 80.0,
        expiryDate: DateTime.now().add(const Duration(days: 10)),
        type: OfferType.general,
        isActive: false,
      ),
      Offer(
        id: '9',
        title: 'Flash Sale',
        description: 'Limited time: 22% off on orders above OMR 120',
        code: 'FLASH22',
        discountPercent: 22,
        maxDiscount: 30.0,
        minOrderValue: 120.0,
        expiryDate: DateTime.now().add(const Duration(days: 3)),
        type: OfferType.general,
        isActive: true,
      ),
      Offer(
        id: '10',
        title: 'Student Special - Expired',
        description: 'Student discount 15% off',
        code: 'STUDENT15',
        discountPercent: 15,
        maxDiscount: 20.0,
        minOrderValue: 30.0,
        expiryDate: DateTime.now().subtract(const Duration(days: 10)),
        type: OfferType.general,
        isActive: false,
      ),
    ];
  }

  static User getDummyUser() {
    return User(
      id: '1',
      name: 'Ahmed Al-Rashid',
      email: 'ahmed@example.com',
      phone: '+968 9123 4567',
      profileImageUrl: 'https://i.pravatar.cc/300',
      loyaltyPoints: 850,
      tier: LoyaltyTier.gold,
      addresses: [
        Address(
          id: '1',
          label: 'Home',
          fullAddress: 'Al Khuwair, Building 123, Apartment 45',
          city: 'Muscat',
          postalCode: '112',
          isDefault: true,
        ),
        Address(
          id: '2',
          label: 'Office',
          fullAddress: 'Al Qurum, Tower 789, Floor 5',
          city: 'Muscat',
          postalCode: '114',
          isDefault: false,
        ),
      ],
    );
  }

  static List<Order> getDummyOrders() {
    return [
      Order(
        id: '1',
        orderNumber: '#ORD-2025-001',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
        subtotal: 45.50,
        deliveryFee: 2.00,
        tax: 2.50,
        discount: 5.00,
        total: 45.00,
        status: OrderStatus.outForDelivery,
        deliveryAddress: 'Al Khuwair, Building 123, Apartment 45',
        paymentMethod: 'Cash on Delivery',
        pointsEarned: 45,
        items: [
          OrderItem(
            productName: 'Fresh Tomatoes',
            imageUrl:
                'https://images.unsplash.com/photo-1592924357228-91a4daadcfea',
            quantity: 2,
            price: 2.50,
          ),
          OrderItem(
            productName: 'Basmati Rice',
            imageUrl:
                'https://images.unsplash.com/photo-1586201375761-83865001e31c',
            quantity: 1,
            price: 12.50,
          ),
        ],
      ),
      Order(
        id: '2',
        orderNumber: '#ORD-2025-002',
        orderDate: DateTime.now().subtract(const Duration(days: 3)),
        subtotal: 68.00,
        deliveryFee: 2.00,
        tax: 3.50,
        discount: 10.00,
        total: 63.50,
        status: OrderStatus.delivered,
        deliveryAddress: 'Al Khuwair, Building 123, Apartment 45',
        paymentMethod: 'Credit Card',
        pointsEarned: 64,
        items: [
          OrderItem(
            productName: 'Olive Oil',
            imageUrl:
                'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5',
            quantity: 1,
            price: 18.00,
          ),
          OrderItem(
            productName: 'Mixed Nuts',
            imageUrl:
                'https://images.unsplash.com/photo-1599599810769-bcde5a160d32',
            quantity: 2,
            price: 8.00,
          ),
        ],
      ),
    ];
  }
}
