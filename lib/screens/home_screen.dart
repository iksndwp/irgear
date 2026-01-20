import 'package:flutter/material.dart';

import '../data/dummy_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// null = tidak ada filter (tampilkan semua)
  String? selectedCategory;

  /// Search query
  String searchQuery = '';

  /// Scroll controller
  final ScrollController _scrollController = ScrollController();

  /// ==========================
  /// FILTERED & SEARCHED PRODUCTS
  /// ==========================
  List<Product> get filteredProducts {
    List<Product> result = dummyProducts;

    // 1. Filter by category
    if (selectedCategory != null) {
      result = result.where((p) => p.category == selectedCategory).toList();
    }

    // 2. Filter by search query
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.category.toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  /// ==========================
  /// UI
  /// ==========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            // ================= MAIN APPBAR =================
            SliverAppBar(
              pinned: true,
              floating: true,
              snap: false,
              expandedHeight: 0,
              collapsedHeight: kToolbarHeight,
              backgroundColor: const Color(0xFF6A4EFD),
              elevation: 4,
              title: const Text(
                'IR Gear Beta',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              forceElevated: innerBoxIsScrolled,
            ),

            // ================= STICKY SEARCH HEADER =================
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickySearchHeaderDelegate(
                searchQuery: searchQuery,
                onSearchChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                onClearSearch: () {
                  setState(() {
                    searchQuery = '';
                  });
                },
                onCartPressed: () {
                  _showCartMessage(context);
                },
              ),
            ),
          ];
        },
        body: _buildBodyContent(),
      ),
    );
  }

  /// ==========================
  /// BODY CONTENT
  /// ==========================
  Widget _buildBodyContent() {
    return CustomScrollView(
      slivers: [
        // ================= CATEGORY FILTER =================
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: _buildCategoryFilter(),
          ),
        ),

        // ================= BEST DEALS =================
        if (searchQuery.isEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 16, bottom: 12),
              child: Text(
                'Best Deals 🔥',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _buildHorizontalProducts(),
          ),
        ],

        // ================= NEW ARRIVAL BANNER =================
        if (searchQuery.isEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 24),
              child: _buildNewArrivalBanner(),
            ),
          ),
        ],

        // ================= BEST PRODUCTS =================
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(left: 16, bottom: 12),
            child: Text(
              'Best Products',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        // ================= PRODUCTS GRID =================
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.70,
            ),
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                return ProductCard(product: filteredProducts[index]);
              },
              childCount: filteredProducts.length,
            ),
          ),
        ),

        // ================= BOTTOM SPACER =================
        const SliverToBoxAdapter(
          child: SizedBox(height: 24),
        ),
      ],
    );
  }

  /// ==========================
  /// CATEGORY FILTER
  /// ==========================
  Widget _buildCategoryFilter() {
    final categories = [
      'Keyboard',
      'Mouse',
      'Audio',
      'Microphone',
      'Mousepad',
    ];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;

          return _CategoryChip(
            label: category,
            isSelected: isSelected,
            onTap: () {
              setState(() {
                /// TOGGLE LOGIC
                if (selectedCategory == category) {
                  selectedCategory = null; // off filter
                } else {
                  selectedCategory = category;
                }
              });
            },
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: categories.length,
      ),
    );
  }

  /// ==========================
  /// BEST DEALS (HORIZONTAL)
  /// ==========================
  Widget _buildHorizontalProducts() {
    final products = filteredProducts.take(5).toList();

    if (products.isEmpty) {
      return const SizedBox(height: 245);
    }

    return SizedBox(
      height: 245,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        itemBuilder: (_, index) {
          return Container(
            width: 178,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ProductCard(product: products[index]),
          );
        },
      ),
    );
  }

  /// ==========================
  /// NEW ARRIVAL BANNER
  /// ==========================
  Widget _buildNewArrivalBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF101D70),
              Color(0xFF2B3FAF),
            ],
          ),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NEW ARRIVAL',
              style: TextStyle(
                color: Colors.amber,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Mechanical\nMastery',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                height: 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ==========================
  /// SHOW CART MESSAGE
  /// ==========================
  void _showCartMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cart screen coming soon!'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

/// =======================================================
/// STICKY SEARCH HEADER DELEGATE
/// =======================================================
class _StickySearchHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback onCartPressed;

  _StickySearchHeaderDelegate({
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onCartPressed,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: const Color(0xFFF7F7FB),
      child: Column(
        children: [
          // Search Bar + Cart
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                // SEARCH BAR
                Expanded(
                  flex: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search products...',
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        suffixIcon: searchQuery.isNotEmpty
                            ? IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          onPressed: onClearSearch,
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xFF6A4EFD),
                            width: 1.5,
                          ),
                        ),
                      ),
                      onChanged: onSearchChanged,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // CART BUTTON
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: onCartPressed,
                      icon: Stack(
                        children: [
                          const Icon(
                            Icons.shopping_cart_outlined,
                            size: 22,
                            color: Color(0xFF6A4EFD),
                          ),
                          // Cart Badge
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 14,
                                minHeight: 14,
                              ),
                              child: const Text(
                                '3',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Search Info jika ada query
          if (searchQuery.isNotEmpty) _buildSearchInfo(),
        ],
      ),
    );
  }

  Widget _buildSearchInfo() {
    // Calculate filtered items count
    int itemCount = 0;
    final products = dummyProducts;

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      itemCount = products.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.category.toLowerCase().contains(query);
      }).length;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Search results for "$searchQuery"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '$itemCount items',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.deepPurple,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => searchQuery.isEmpty ? 72 : 100;

  @override
  double get minExtent => searchQuery.isEmpty ? 72 : 100;

  @override
  bool shouldRebuild(_StickySearchHeaderDelegate oldDelegate) {
    return searchQuery != oldDelegate.searchQuery ||
        onSearchChanged != oldDelegate.onSearchChanged ||
        onClearSearch != oldDelegate.onClearSearch ||
        onCartPressed != oldDelegate.onCartPressed;
  }
}

/// =======================================================
/// CATEGORY CHIP
/// =======================================================
class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6B4EFF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : Colors.grey.withValues(alpha: 0.3),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}