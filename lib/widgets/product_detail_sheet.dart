import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';


import '../models/product.dart';

class ProductDetailSheet extends StatefulWidget {
  final Product product;

  const ProductDetailSheet({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends State<ProductDetailSheet> {
  int _currentImageIndex = 0;
  int _quantity = 1;
  String? _selectedColor;

  @override
  void initState() {
    super.initState();
    if (widget.product.availableColors.isNotEmpty) {
      _selectedColor = widget.product.availableColors.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _buildImageCarousel(),
                        const SizedBox(height: 16),
                        _buildProductInfo(rupiah),
                        if (widget.product.availableColors.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          _buildColorSelection(),
                        ],
                        const SizedBox(height: 20),
                        _buildTabs(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _buildBottomBar(rupiah),
          ],
        );
      },
    );
  }

  // ================= IMAGE CAROUSEL =================
  Widget _buildImageCarousel() {
    final images = widget.product.allImages;

    return Column(
      children: [
        SizedBox(
          height: 280,
          child: CarouselSlider(
            options: CarouselOptions(
              viewportFraction: 1,
              autoPlay: images.length > 1,
              enableInfiniteScroll: images.length > 1,
              onPageChanged: (index, _) {
                setState(() => _currentImageIndex = index);
              },
            ),
            items: images.map((img) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  img,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported, size: 48),
                      ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        if (images.length > 1)
          AnimatedSmoothIndicator(
            activeIndex: _currentImageIndex,
            count: images.length,
            effect: ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.deepPurple,
              dotColor: Colors.grey.shade300,
            ),
          ),
      ],
    );
  }

  // ================= PRODUCT INFO =================
  Widget _buildProductInfo(NumberFormat rupiah) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.product.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.deepPurple.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(widget.product.category,
              style: const TextStyle(
                  color: Colors.deepPurple, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 12),
        Text(
          rupiah.format(widget.product.price),
          style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2563EB)),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Text('Quantity:', style: TextStyle(fontSize: 16)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.remove),
              onPressed: _quantity > 1
                  ? () => setState(() => _quantity--)
                  : null,
            ),
            Text('$_quantity',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => setState(() => _quantity++),
            ),
          ],
        ),
      ],
    );
  }

  // ================= COLOR =================
  Widget _buildColorSelection() {
    return Wrap(
      spacing: 12,
      children: widget.product.availableColors.map((c) {
        final selected = c == _selectedColor;
        return ChoiceChip(
          label: Text(c),
          selected: selected,
          onSelected: (_) => setState(() => _selectedColor = c),
        );
      }).toList(),
    );
  }

  // ================= TABS =================
  Widget _buildTabs() {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: const [
          TabBar(
            labelColor: Colors.deepPurple,
            tabs: [
              Tab(text: 'Description'),
              Tab(text: 'Specs'),
              Tab(text: 'Reviews'),
            ],
          ),
          SizedBox(
            height: 280,
            child: TabBarView(
              children: [
                _DescriptionTab(),
                _SpecsTab(),
                _ReviewsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM BAR =================
  Widget _buildBottomBar(NumberFormat rupiah) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withValues(alpha: 0.1),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            context.read<CartProvider>().addToCart(
              widget.product,
              quantity: _quantity,
            );

            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Cihuyy~ Masok Keranjang'),
                duration: Duration(seconds: 2),
              ),
            );
          },
          child: Text(
            'Add to Cart • ${rupiah.format(widget.product.price * _quantity)}',
          ),
        ),
      ),
    );
  }
}

// ================= TABS CONTENT =================
class _DescriptionTab extends StatelessWidget {
  const _DescriptionTab();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text('Product description here'),
    );
  }
}

class _SpecsTab extends StatelessWidget {
  const _SpecsTab();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Specifications'));
  }
}

class _ReviewsTab extends StatelessWidget {
  const _ReviewsTab();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> reviews = [
      {'name': 'Alex', 'rating': 5, 'comment': 'Great!'},
      {'name': 'Sarah', 'rating': 4, 'comment': 'Solid build'},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: reviews.map((r) {
        final name = r['name'] as String;
        final rating = r['rating'] as int;
        return ListTile(
          leading: CircleAvatar(child: Text(name[0])),
          title: Text(name),
          subtitle: Text(r['comment'] as String),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              rating,
                  (_) => const Icon(Icons.star, size: 14, color: Colors.amber),
            ),
          ),
        );
      }).toList(),
    );
  }
}
