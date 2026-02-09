import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../providers/cart_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedCategory;
  String searchQuery = '';

  final ScrollController _scrollController = ScrollController();

  // ==========================
  // FILTERED PRODUCTS
  // ==========================
  List<Product> get filteredProducts {
    List<Product> result = dummyProducts;

    if (selectedCategory != null) {
      result = result.where((p) => p.category == selectedCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      result = result.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.category.toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              pinned: true,
              backgroundColor: const Color(0xFF6A4EFD),
              title: const Text(
                'IR Gear Beta',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),

            SliverPersistentHeader(
              pinned: true,
              delegate: _StickySearchHeaderDelegate(
                searchQuery: searchQuery,
                onSearchChanged: (v) => setState(() => searchQuery = v),
                onClearSearch: () => setState(() => searchQuery = ''),
                onCartPressed: () => _showCartMessage(context),
              ),
            ),
          ];
        },
        body: _buildBody(),
      ),
    );
  }

  // ==========================
  // BODY
  // ==========================
  Widget _buildBody() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: _buildCategoryFilter(),
          ),
        ),

        if (searchQuery.isEmpty) ...[
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 16, bottom: 12),
              child: Text(
                'Best Deals 🔥',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _buildHorizontalProducts()),
        ],

        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(left: 16, bottom: 12, top: 16),
            child: Text(
              'Best Products',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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

        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  // ==========================
  // CATEGORY FILTER
  // ==========================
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
                selectedCategory =
                isSelected ? null : category; // toggle
              });
            },
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: categories.length,
      ),
    );
  }

  // ==========================
  // BEST DEALS
  // ==========================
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
          return SizedBox(
            width: 178,
            child: ProductCard(product: products[index]),
          );
        },
      ),
    );
  }

  void _showCartMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cart screen coming soon'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

//
// ===============================
// STICKY SEARCH HEADER
// ===============================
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
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          Expanded(
            flex: 8,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: onClearSearch,
                )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: onSearchChanged,
            ),
          ),
          const SizedBox(width: 12),

          // CART BUTTON + BADGE
          Expanded(
            flex: 2,
            child: Consumer<CartProvider>(
              builder: (context, cart, _) {
                return IconButton(
                  onPressed: onCartPressed,
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        color: Color(0xFF6A4EFD),
                      ),
                      if (cart.items.isNotEmpty)
                        Positioned(
                          right: -4,
                          top: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              cart.items.length.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 72;
  @override
  double get minExtent => 72;

  @override
  bool shouldRebuild(covariant _StickySearchHeaderDelegate oldDelegate) {
    return searchQuery != oldDelegate.searchQuery;
  }
}

//
// ===============================
// CATEGORY CHIP
// ===============================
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
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6B4EFF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade300,
          ),
        ),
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