import 'dart:math';

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../data/dummy_products.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'new_arrival_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ==========================
  // DATA SOURCE (sementara)
  // ==========================

  List<Product> get bestDeals {
    return dummyProducts
        .where((p) => p.isDiscount)
        .take(5)
        .toList();
  }

  List<Product> get bestProducts {
    final products = [...dummyProducts];

    products.sort(
          (a, b) => b.sold.compareTo(a.sold),
    );

    return products.take(5).toList();
  }

  List<Product> get newArrivals {
    const newArrivalIds = [
      'k2',
      'a3',
      'mic1',
      'm2',
    ];

    return dummyProducts
        .where((p) => newArrivalIds.contains(p.id))
        .toList();
  }

  // ==========================
  // UI
  // ==========================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: CustomScrollView(
        slivers: [
          // ================= APP BAR =================
          SliverAppBar(
            pinned: true,
            backgroundColor: const Color(0xFFFFFFFF),
            title: const Text(
              'IR Gear',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),

          // ================= ADS CAROUSEL =================
          SliverToBoxAdapter(
            child: _buildAdsCarousel(),
          ),

          // ================= BEST DEALS =================
          _buildSectionTitle('Best Deals 🔥'),
          SliverToBoxAdapter(
            child: _buildHorizontalList(bestDeals),
          ),

          // ================= NEW ARRIVAL =================
          SliverToBoxAdapter(
            child: _buildNewArrivalBanner(context),
          ),

          // ================= BEST PRODUCTS =================
          _buildSectionTitle('Best Products'),
          SliverToBoxAdapter(
            child: _buildHorizontalList(bestProducts),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 32),
          ),
        ],
      ),
    );
  }

  // ==========================
  // ADS CAROUSEL (FIXED SIZE)
  // ==========================
  Widget _buildAdsCarousel() {
    final ads = [
      {
        'title': 'Gaming Gear Sale',
        'subtitle': 'Up to 30% OFF',
      },
      {
        'title': 'Mechanical Keyboard Week',
        'subtitle': 'Feel the real switch',
      },
      {
        'title': 'Upgrade Your Setup',
        'subtitle': 'Pro gear starts here',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 150,
          // ✅ ukuran FIX
          viewportFraction: 0.9,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 4),
          enableInfiniteScroll: true,
        ),
        items: ads.map((ad) {
          return SizedBox(
            height: 150,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1E2A78),
                    Color(0xFF3A4ED5),
                  ],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ad['title']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ad['subtitle']!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ==========================
  // SECTION TITLE
  // ==========================
  SliverToBoxAdapter _buildSectionTitle(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ==========================
  // HORIZONTAL PRODUCT LIST
  // ==========================
  Widget _buildHorizontalList(List<Product> products) {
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

  // ==========================
  // NEW ARRIVAL BANNER (CLICKABLE)
  // ==========================
  Widget _buildNewArrivalBanner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    NewArrivalScreen(
                      products: newArrivals, // ✅ WAJIB
                    ),
              ),
            );
          },
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF101D70),
                  Color(0xFF2B3FAF),
                ],
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.all(22),
              child: Column(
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
                    'Discover the latest\nmechanical gear',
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
          ),
        ),
      ),
    );
  }
}