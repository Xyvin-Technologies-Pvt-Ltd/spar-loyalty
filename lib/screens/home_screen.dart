import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../models/banner_item.dart';
import '../services/dummy_data.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/banner_carousel.dart';
import '../providers/cart_provider.dart';
import '../providers/language_provider.dart';
import '../config/strings.dart';
import '../config/theme/colors.dart';
import '../config/theme/text_styles.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  List<Category> _categories = [];
  List<BannerItem> _banners = [];
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    setState(() {
      _products = DummyData.getProducts();
      _filteredProducts = _products;
      _categories = DummyData.getCategories();
      _banners = DummyData.getBanners();
    });
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty && _selectedCategoryId == null) {
        _filteredProducts = _products;
      } else {
        _filteredProducts = _products.where((product) {
          final matchesSearch = query.isEmpty ||
              product.name.toLowerCase().contains(query.toLowerCase());
          final matchesCategory = _selectedCategoryId == null ||
              product.category == _selectedCategoryId;
          return matchesSearch && matchesCategory;
        }).toList();
      }
    });
  }

  void _selectCategory(String? categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
      _filterProducts(_searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final lang = languageProvider.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: SPARColors.sparGreen,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: SPARColors.sparGreen.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                AppStrings.get('app_name', lang),
                style: SPARTextStyles.headlineMedium(context,
                    color: SPARColors.white),
              ),
            ),
            const Spacer(),
          ],
        ),
        actions: [
          // Offers icon
          IconButton(
            icon: const Icon(Icons.local_offer_outlined),
            color: SPARColors.sparRed,
            onPressed: () {
              // TODO: Navigate to offers screen
            },
            tooltip: 'Offers',
          ),
          const SizedBox(width: 4),
          // Cart icon with badge
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined),
                    color: SPARColors.sparGreen,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CartScreen()),
                      );
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: SPARColors.sparRed,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: SPARColors.sparRed.withOpacity(0.4),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 20,
                          minHeight: 20,
                        ),
                        child: Center(
                          child: Text(
                            '${cart.itemCount}',
                            style: const TextStyle(
                              color: SPARColors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _loadData();
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Container(
                  decoration: BoxDecoration(
                    color: SPARColors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: SPARColors.black.withOpacity(0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _filterProducts,
                    decoration: InputDecoration(
                      hintText: AppStrings.get('search', lang),
                      hintStyle: TextStyle(color: SPARColors.mediumGrey),
                      prefixIcon:
                          const Icon(Icons.search, color: SPARColors.sparGreen),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear,
                                  color: SPARColors.mediumGrey),
                              onPressed: () {
                                _searchController.clear();
                                _filterProducts('');
                              },
                            )
                          : const Icon(Icons.mic_outlined,
                              color: SPARColors.sparGreen),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: SPARColors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                    ),
                  ),
                ),
              ),

              // Quick Action Cards
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
                child: SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildQuickActionCard(
                        context,
                        icon: Icons.local_offer,
                        label: 'Deals',
                        color: SPARColors.sparRed,
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),
                      _buildQuickActionCard(
                        context,
                        icon: Icons.flash_on,
                        label: 'Flash Sale',
                        color: SPARColors.sparYellow,
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),
                      _buildQuickActionCard(
                        context,
                        icon: Icons.card_giftcard,
                        label: 'Rewards',
                        color: SPARColors.sparGreen,
                        onTap: () {},
                      ),
                      const SizedBox(width: 12),
                      _buildQuickActionCard(
                        context,
                        icon: Icons.stars,
                        label: 'Top Offers',
                        gradient: SPARColors.goldGradient,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),

              // Banner Carousel
              BannerCarousel(banners: _banners),
              const SizedBox(height: 24),

              // Categories
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  AppStrings.get('categories', lang),
                  style: SPARTextStyles.headlineMedium(context),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: CategoryChip(
                        category: category,
                        onTap: () {
                          _selectCategory(
                            _selectedCategoryId == category.id
                                ? null
                                : category.id,
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Products Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedCategoryId != null
                          ? _categories
                              .firstWhere((c) => c.id == _selectedCategoryId)
                              .name
                          : AppStrings.get('for_you', lang),
                      style: SPARTextStyles.headlineMedium(context),
                    ),
                    if (_selectedCategoryId != null)
                      TextButton(
                        onPressed: () => _selectCategory(null),
                        child: Text(
                          'View All',
                          style: SPARTextStyles.labelLarge(context,
                              color: SPARColors.sparGreen),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Products Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: _filteredProducts.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Text(
                            'No products found',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: Colors.grey,
                                    ),
                          ),
                        ),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.68,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: _filteredProducts.length,
                        itemBuilder: (context, index) {
                          return ProductCard(product: _filteredProducts[index]);
                        },
                      ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    Color? color,
    LinearGradient? gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        decoration: BoxDecoration(
          color: color != null ? color.withOpacity(0.1) : null,
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: (color ?? SPARColors.sparGreen).withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: gradient != null
                  ? SPARColors.white
                  : (color ?? SPARColors.sparGreen),
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: SPARTextStyles.labelMedium(
                context,
                color: gradient != null
                    ? SPARColors.white
                    : (color ?? SPARColors.sparGreen),
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
