# SPAR Oman - Flutter Grocery Delivery App

## 🚀 Quick Start

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator (for Mac) or Android Emulator

### Installation Steps

1. **Install Dependencies**

   ```bash
   flutter pub get
   ```

2. **Run the App**

   ```bash
   flutter run
   ```

3. **Build APK (Android)**

   ```bash
   flutter build apk --release
   ```

4. **Build IPA (iOS)**
   ```bash
   flutter build ios --release
   ```

## 📱 App Features

### ✅ Implemented Features

1. **Home Screen**

   - Search functionality for products
   - Category browsing with emoji icons
   - Dynamic promotional banners with auto-scroll
   - Product grid with filtering
   - Add to cart and wishlist from home

2. **Product Details**

   - Multiple product images with carousel
   - Detailed product information
   - Nutritional information
   - Stock availability status
   - Ratings and reviews count
   - Add to cart / Buy now options
   - Wishlist toggle

3. **Shopping Cart**

   - Cart items management
   - Quantity adjustment
   - Price breakdown (subtotal, delivery, tax, discount)
   - Empty cart state
   - Proceed to checkout

4. **Checkout Process**

   - Multiple delivery address selection
   - Payment method selection (Cash on Delivery, Credit Card, Wallet)
   - Bank offers and coupons display
   - Apply discount codes
   - Loyalty points earning preview
   - Order placement with success feedback

5. **Orders & Tracking**

   - Order history with status
   - Order details view
   - Track order with visual status timeline
   - Reorder functionality
   - Order status: Placed → Confirmed → Preparing → Out for Delivery → Delivered

6. **Loyalty & Rewards**

   - Three-tier system: Silver, Gold, Platinum
   - Points balance display
   - Progress tracker to next tier
   - Tier benefits breakdown
   - How to earn points guide
   - Points redemption options

7. **Profile & Settings**

   - User profile with loyalty card
   - Manage delivery addresses
   - Payment methods
   - Language toggle (English/Arabic)
   - Theme toggle (Light/Dark mode)
   - Customer support access
   - Logout functionality

8. **Global Features**
   - Multi-language support (English & Arabic)
   - Dark/Light theme support
   - Persistent preferences (theme & language)
   - Beautiful Swiggy-like UI/UX
   - SPAR brand colors (Green, Red, Yellow)
   - Smooth animations and transitions

## 🎨 Design & UI

- **Design Style**: Modern, minimalistic, Swiggy-inspired
- **Color Scheme**:
  - Primary: SPAR Green (#00A651)
  - Secondary: SPAR Red (#E31E24)
  - Accent: SPAR Yellow (#FDB913)
- **Typography**: Google Fonts - Poppins
- **Theme**: Material Design 3 with custom theming
- **Responsive**: Mobile-optimized layouts

## 📊 Dummy Data

The app includes comprehensive dummy data for:

- 16+ products across 8 categories
- Fresh Food, Groceries, Beverages, Dairy, Snacks, Bakery, etc.
- 3 promotional banners
- 4 offers (Bank offers, First order, Weekend special, Loyalty rewards)
- 2 sample orders with different statuses
- User with Gold tier loyalty status
- Multiple delivery addresses

## 🏗️ Project Structure

```
lib/
├── config/
│   ├── strings.dart          # Multi-language strings
│   └── theme.dart            # App theme configuration
├── models/
│   ├── banner_item.dart      # Banner data model
│   ├── cart_item.dart        # Cart item model
│   ├── category.dart         # Category model
│   ├── offer.dart            # Offer/coupon model
│   ├── order.dart            # Order model
│   ├── product.dart          # Product model
│   └── user.dart             # User & Address models
├── providers/
│   ├── cart_provider.dart    # Cart state management
│   ├── wishlist_provider.dart # Wishlist state
│   ├── theme_provider.dart   # Theme state
│   └── language_provider.dart # Language state
├── screens/
│   ├── main_screen.dart      # Bottom navigation
│   ├── home_screen.dart      # Home page
│   ├── product_detail_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── orders_screen.dart
│   ├── profile_screen.dart
│   └── loyalty_screen.dart
├── services/
│   └── dummy_data.dart       # All dummy data
├── widgets/
│   ├── product_card.dart     # Product card widget
│   ├── category_chip.dart    # Category chip widget
│   └── banner_carousel.dart  # Banner carousel
└── main.dart                 # App entry point
```

## 🔧 State Management

- **Provider Pattern** for state management
- **CartProvider**: Manages shopping cart
- **WishlistProvider**: Manages wishlist items
- **ThemeProvider**: Manages theme (light/dark)
- **LanguageProvider**: Manages language (en/ar)

## 🌐 Multi-Language Support

The app supports:

- **English** (default)
- **Arabic** (العربية)

Toggle between languages from the Profile screen.

## 🎨 Theme Support

- **Light Mode** (default)
- **Dark Mode**

Toggle from the Profile screen. Preference is persisted using SharedPreferences.

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1 # State management
  google_fonts: ^6.1.0 # Custom fonts
  flutter_svg: ^2.0.9 # SVG support
  cached_network_image: ^3.3.0 # Image caching
  shimmer: ^3.0.0 # Loading effects
  intl: ^0.19.0 # Date formatting
  shared_preferences: ^2.2.2 # Local storage
  uuid: ^4.2.2 # Unique IDs
```

## 🚦 How to Test

1. **Browse Products**

   - Open app → See home screen with categories and products
   - Use search bar to find products
   - Click on categories to filter

2. **Add to Cart**

   - Click + button on product cards
   - Or open product details and click "Add to Cart"

3. **Manage Cart**

   - View cart from bottom navigation or cart icon
   - Adjust quantities
   - Proceed to checkout

4. **Complete Order**

   - Select delivery address
   - Choose payment method
   - Apply offers/coupons
   - Place order
   - See success message with loyalty points earned

5. **View Orders**

   - Go to Orders tab
   - See order history
   - Track order status
   - Reorder items

6. **Loyalty Program**

   - Go to Profile
   - Click on loyalty card
   - See points balance and tier
   - View benefits and redemption options

7. **Settings**
   - Toggle dark/light theme
   - Switch language (English/Arabic)
   - View addresses

## 🎯 Key Highlights

✅ **No Backend Required** - All data is dummy/mock data
✅ **Production-Ready UI** - Beautiful, polished interface
✅ **Complete User Journey** - From browsing to order completion
✅ **State Persistence** - Theme and language preferences saved
✅ **Smooth Animations** - Swiggy-like smooth transitions
✅ **Comprehensive Features** - All features from requirements
✅ **Clean Architecture** - Well-organized, maintainable code
✅ **Type-Safe** - Full type safety throughout

## 📸 Screenshots

The app includes screens for:

- Splash/Home with banners and categories
- Product browsing and search
- Product details with images carousel
- Shopping cart with price breakdown
- Checkout with addresses and payments
- Order history and tracking
- Loyalty rewards and tiers
- Profile and settings

## 🔮 Future Enhancements (if backend added)

- Real-time inventory sync
- Push notifications
- Live order tracking with maps
- Online payment integration
- User authentication
- Order history sync
- Product recommendations based on history
- Reviews and ratings submission

## 📝 Notes

- All images are loaded from Unsplash (free stock images)
- Currency used: OMR (Omani Rial)
- 5% tax applied on all orders
- OMR 2.00 fixed delivery fee
- Loyalty points = OMR 1 spent = 1 point (varies by tier)

## 🤝 Support

For any issues or questions, refer to the Flutter documentation:

- [Flutter Docs](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design 3](https://m3.material.io/)

---

**Built with ❤️ using Flutter**
