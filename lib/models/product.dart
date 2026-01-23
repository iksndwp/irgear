class Product {
  final String id;
  final String name;
  final String category;
  final int price;
  final String imageUrl;

  final int sold;
  final bool isDiscount;

  final List<String> galleryImages;
  final List<String> availableColors;
  final String description;
  final Map<String, String> specifications;
  final List<Map<String, dynamic>> reviews;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.sold = 0,
    this.isDiscount = false,
    this.galleryImages = const [],
    this.availableColors = const [],
    this.description = '',
    this.specifications = const {},
    this.reviews = const [],
  });

  /// 🔹 FIX UNTUK PRODUCT DETAIL SHEET
  List<String> get allImages {
    if (galleryImages.isEmpty) {
      return [imageUrl];
    }
    return [imageUrl, ...galleryImages];
  }

  int get discountPrice {
    if (!isDiscount) return price;
    return price - (price * 30 ~/ 100);
  }

  int get finalPrice {
    return isDiscount ? discountPrice : price;
  }
}